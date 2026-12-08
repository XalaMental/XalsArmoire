-- ItemMarkers.lua
-- Xal's Armoire - flags a missing appearance right where you're deciding
-- about the item: loot window, group-loot rolls, vendor windows, quest
-- rewards, your bags (Blizzard's, or Baganator, Bagnon, Combuctor,
-- BetterBags, ElvUI, EllesmereUI or AdiBags), and a line on any item tooltip.
--
-- Everything here asks the client live (Data:ItemAppearanceStatus) rather than
-- reading the cached to-do list, because these windows hand over an item LINK
-- and the answer has to be right the instant something gets collected.

local addonName, addonTable = ...
local ItemMarkers   = addonTable.ItemMarkers
local Data          = addonTable.AppearanceData
local SettingsPanel = addonTable.SettingsPanel

local MARKER_TEXTURE = "Interface\\AddOns\\XalsArmoire\\Textures\\MinimapIcon_v1.png"
local MARKER_SIZE    = 18

local ACCENT = "|cffb88c38"
local RESET  = "|r"

-- ── The marker itself ────────────────────────────────────────────
-- One small texture per item button, created the first time that button
-- needs it and reused after (loot rows, merchant slots and reward buttons
-- are all recycled by Blizzard's own UI). Kept in our own table rather than as
-- a field on the button: some bag addons ask for exactly that.
local markers = setmetatable({}, { __mode = "k" })

local function SetMarker(button, link)
    if not button then return end

    local show = false
    if link and SettingsPanel:Get("markItems") then
        show = Data:ItemAppearanceStatus(link) == "missing"
    end

    local marker = markers[button]
    if not show then
        if marker then marker:Hide() end
        return
    end

    if not marker then
        marker = button:CreateTexture(nil, "OVERLAY", nil, 7)
        marker:SetTexture(MARKER_TEXTURE)
        marker:SetSize(MARKER_SIZE, MARKER_SIZE)
        marker:SetPoint("TOPLEFT", button, "TOPLEFT", -4, 4)
        markers[button] = marker
    end
    marker:Show()
end

-- ── Loot window ──────────────────────────────────────────────────
-- LootFrame builds its rows through a ScrollBox, so a row is initialised
-- again every time it's reused. Registering on the ScrollBox's own
-- "initialized" event is what keeps the marker matched to the item the row
-- is showing right now.
local function HookLootWindow()
    if not (LootFrame and LootFrame.ScrollBox and ScrollUtil
        and ScrollUtil.AddInitializedFrameCallback) then
        return
    end

    ScrollUtil.AddInitializedFrameCallback(LootFrame.ScrollBox, function(_, frame, elementData)
        local slotIndex = elementData and elementData.slotIndex
        local link = slotIndex and GetLootSlotLink(slotIndex)
        SetMarker(frame.Item, link)
    end, ItemMarkers, false)
end

-- ── Group-loot rolls (Need / Greed popups) ───────────────────────
-- GroupLootFrame1-4 are fixed, reused frames; rollID is set just before each
-- one is shown, so reading it on show is always current.
local function HookRollFrames()
    local count = NUM_GROUP_LOOT_FRAMES or 4
    for i = 1, count do
        local rollFrame = _G["GroupLootFrame" .. i]
        if rollFrame and rollFrame.IconFrame then
            rollFrame:HookScript("OnShow", function(self)
                local link = self.rollID and GetLootRollItemLink(self.rollID)
                SetMarker(self.IconFrame, link)
            end)
        end
    end
end

-- ── Vendor window ────────────────────────────────────────────────
-- MerchantFrame_Update covers both the merchant and buyback tabs. The same
-- ten-or-twelve buttons are reused for both, so buyback has to clear what
-- the merchant tab left behind.
local function MarkMerchant()
    if not MerchantFrame then return end

    local onMerchantTab = (MerchantFrame.selectedTab or 1) == 1
    local perPage = MERCHANT_ITEMS_PER_PAGE or 10

    for i = 1, math.max(perPage, 12) do
        local button = _G["MerchantItem" .. i .. "ItemButton"]
        if button then
            local link = onMerchantTab and button.hasItem and button.link or nil
            SetMarker(button, link)
        end
    end
end

-- ── Quest rewards ────────────────────────────────────────────────
local function MarkQuestRewards()
    local rewardsFrame = QuestInfoFrame and QuestInfoFrame.rewardsFrame
    local buttons = rewardsFrame and rewardsFrame.RewardButtons
    if not buttons then return end

    for i = 1, #buttons do
        local button = buttons[i]
        local link
        if button:IsShown() and button.objectType == "item" and button.type then
            if QuestInfoFrame.questLog then
                link = GetQuestLogItemLink(button.type, button:GetID())
            else
                link = GetQuestItemLink(button.type, button:GetID())
            end
        end
        SetMarker(button, link)
    end
end

-- ── Bags ─────────────────────────────────────────────────────────
-- Every bag button we've looked at, with the item it was showing, so the marks
-- can be re-judged after a look is collected or the setting is changed.
local bagButtons = setmetatable({}, { __mode = "k" })

local function MarkBagButton(button, link)
    if not button then return end
    bagButtons[button] = link or false
    SetMarker(button, link or nil)
end

-- Blizzard's own bags. Each bag frame (the combined one, or the separate ones)
-- redraws through its own UpdateItems, and its buttons know their bag and slot.
local bagFrames = {}

local function MarkBagFrame(frame)
    if not (frame and frame.EnumerateValidItems and frame:IsShown()) then return end
    if not (C_Container and C_Container.GetContainerItemLink) then return end

    for first, second in frame:EnumerateValidItems() do
        -- The iterator hands back (index, button), or just the button.
        local button = second or first
        if type(button) == "table" and button.GetBagID and button.GetID then
            MarkBagButton(button, C_Container.GetContainerItemLink(button:GetBagID(), button:GetID()))
        end
    end
end

local function HookBagFrame(frame)
    if not frame or bagFrames[frame] then return end
    bagFrames[frame] = true

    if frame.UpdateItems then
        hooksecurefunc(frame, "UpdateItems", MarkBagFrame)
    end
    -- Opening a bag doesn't always redraw its items, so look on show too, one
    -- frame later once the buttons are in place.
    frame:HookScript("OnShow", function(self)
        C_Timer.After(0, function() MarkBagFrame(self) end)
    end)
end

local function HookBlizzardBags()
    HookBagFrame(ContainerFrameCombinedBags)

    local separate = ContainerFrameContainer and ContainerFrameContainer.ContainerFrames
    for i = 1, #(separate or {}) do
        HookBagFrame(separate[i])
    end
end

-- Baganator draws its own bags, so Blizzard's hooks never reach them. It lets
-- another addon add a corner icon instead; players can move or turn it off in
-- Baganator's own icon settings.
local function HookBaganator()
    local api = Baganator and Baganator.API
    if not (api and api.RegisterCornerWidget) then return end

    api.RegisterCornerWidget("Xal's Armoire: missing look", "xals_armoire_missing",
        function(_, details)
            if not SettingsPanel:Get("markItems") then return false end
            return details.itemLink ~= nil
                and Data:ItemAppearanceStatus(details.itemLink) == "missing"
        end,
        function(itemButton)
            local holder = CreateFrame("Frame", nil, itemButton)
            holder:SetSize(MARKER_SIZE - 3, MARKER_SIZE - 3)
            local texture = holder:CreateTexture(nil, "OVERLAY")
            texture:SetTexture(MARKER_TEXTURE)
            texture:SetAllPoints()
            return holder
        end,
        { corner = "top_left", priority = 1 })
end

-- Bagnon and Combuctor (same author, same item button underneath).
local function HookBagnon()
    for _, name in ipairs({ "Bagnon", "Combuctor" }) do
        local addon = _G[name]
        if type(addon) == "table" and addon.Item and addon.Item.Update then
            hooksecurefunc(addon.Item, "Update", function(button)
                MarkBagButton(button, button.info and button.info.hyperlink)
            end)
        end
    end
end

-- BetterBags announces every item button it draws or clears.
local function HookBetterBags()
    local ace = LibStub and LibStub("AceAddon-3.0", true)
    local addon = ace and ace:GetAddon("BetterBags", true)
    local events = addon and addon:GetModule("Events", true)
    if not (events and events.RegisterMessage) then return end

    events:RegisterMessage("item/Updated", function(_, item, button)
        local data = not item.isFreeSlot and item.GetItemData and item:GetItemData()
        MarkBagButton(button, data and data.itemInfo and data.itemInfo.itemLink)
    end)
    events:RegisterMessage("item/Clearing", function(_, _, button)
        MarkBagButton(button, nil)
    end)
end

local function HookElvUI()
    local E = type(ElvUI) == "table" and ElvUI[1]
    local B = E and E.GetModule and E:GetModule("Bags", true)
    if not (B and B.UpdateSlot) then return end

    hooksecurefunc(B, "UpdateSlot", function(_, bagFrame, bagID, slotID)
        local bag = bagFrame and bagFrame.Bags and bagFrame.Bags[bagID]
        local slot = bag and bag[slotID]
        if slot then MarkBagButton(slot, slot.itemLink) end
    end)
end

-- EllesmereUI Bags has its own door for this. Its item buttons are secure, so
-- the mark goes on the overlay it provides, not on the button itself.
local function HookEllesmereBags()
    if not (EUI_Bags and EUI_Bags.RegisterItemOverlayIcon) then return end

    EUI_Bags.RegisterItemOverlayIcon("XalsArmoire", function(button, data)
        MarkBagButton(button._textOverlay, data and data.itemLink)
    end)
end

local function HookAdiBags()
    local ace = LibStub and LibStub("AceAddon-3.0", true)
    local messages = LibStub and LibStub("AceEvent-3.0", true)
    if not (ace and messages and ace:GetAddon("AdiBags", true)) then return end

    local listener = {}
    messages:Embed(listener)
    listener:RegisterMessage("AdiBags_UpdateButton", function(_, button)
        MarkBagButton(button, button.itemLink)
    end)
end

-- Redraws the bag marks: after a look is collected, or the setting is changed.
function ItemMarkers:RefreshBags()
    for frame in pairs(bagFrames) do
        MarkBagFrame(frame)
    end
    for button, link in pairs(bagButtons) do
        SetMarker(button, link or nil)
    end

    local api = Baganator and Baganator.API
    if api and api.RequestItemButtonsRefresh and Baganator.Constants then
        api.RequestItemButtonsRefresh({ Baganator.Constants.RefreshReason.ItemWidgets })
    end
end

-- ── Tooltip line ─────────────────────────────────────────────────
local function OnItemTooltip(tooltip)
    if not SettingsPanel:Get("tooltipLine") then return end
    if not (TooltipUtil and TooltipUtil.GetDisplayedItem) then return end

    local _, link = TooltipUtil.GetDisplayedItem(tooltip)
    if not link then return end

    local status = Data:ItemAppearanceStatus(link)
    if status == "missing" then
        tooltip:AddLine(ACCENT .. "Xal's Armoire:" .. RESET
            .. " you don't have this appearance yet")
    elseif status == "shared" then
        tooltip:AddLine(ACCENT .. "Xal's Armoire:" .. RESET
            .. " |cff999999you have this look from another item|r")
    end
end

local function HookTooltips()
    if not (TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall
        and Enum and Enum.TooltipDataType) then
        return
    end

    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tooltip)
        -- A failed lookup here must never take the item tooltip down with it.
        pcall(OnItemTooltip, tooltip)
    end)
end

-- ── Wiring ───────────────────────────────────────────────────────
function ItemMarkers:Init()
    HookLootWindow()
    HookRollFrames()
    HookTooltips()
    HookBlizzardBags()
    HookBaganator()
    HookBagnon()
    HookBetterBags()
    HookElvUI()
    HookEllesmereBags()
    HookAdiBags()

    local collected = CreateFrame("Frame")
    collected:RegisterEvent("TRANSMOG_COLLECTION_SOURCE_ADDED")
    collected:RegisterEvent("TRANSMOG_COLLECTION_SOURCE_REMOVED")
    collected:SetScript("OnEvent", function()
        C_Timer.After(0.5, function() ItemMarkers:RefreshBags() end)
    end)

    if MerchantFrame_Update then
        hooksecurefunc("MerchantFrame_Update", MarkMerchant)
    end
    -- QuestInfo_Display, not QuestInfo_ShowRewards: Blizzard's quest
    -- templates hold the rewards function by reference, so hooking it by
    -- name would never fire. QuestInfo_Display is called by name, and by the
    -- time it returns the reward buttons are laid out.
    if QuestInfo_Display then
        hooksecurefunc("QuestInfo_Display", MarkQuestRewards)
    end
end
