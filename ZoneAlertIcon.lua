-- ZoneAlertIcon.lua
-- Xal's Armoire - a floating icon, separate from the fixed minimap button,
-- that only exists on screen while the zone you're standing in has an
-- appearance you can actually go and get right now. A small badge shows
-- how many.
--
-- Deliberately NOT a persistent icon like Reins' equivalent - there is no
-- "idle" state and no "last worked on" reminder. If this zone has nothing,
-- there is no icon, full stop. The minimap button already covers settings
-- and the always-available tracker, so this one control does exactly one
-- job: tell you when to look up.
--
-- Left-click does nothing yet (reserved). Right-click opens the tracker on
-- its Zone tab (2026-09-29 - was just Tracker:Show(); now Zone is a real
-- 4th tab of its own, same pattern as Reins/Compass).
--
-- The glow is copied from Xal's Reins' own floating alert icon (itself
-- copied from Quest Compass), so it reads as the same visual language
-- across the family - Interface\Cooldown\star4, ADD blend, 1.875x the
-- icon, Brand.HEADER_COLOR, 0.35-0.85 alpha bounce over 1.1s. The badge is
-- the same technique as Reins' own zone badge (added 2026-09-29) - a real
-- circle (Blizzard's round indicator asset, recolored), not a backdrop-
-- textured square, with a thin dark ring behind it so it doesn't blend
-- into the icon art underneath.

local addonName, addonTable = ...
addonTable.ZoneAlertIcon = addonTable.ZoneAlertIcon or {}
local Alert = addonTable.ZoneAlertIcon
local Brand = addonTable.BrandStyle
local Data  = addonTable.AppearanceData

local ICON_SIZE = 40
local ICON_PATH = "Interface\\AddOns\\XalsArmoire\\Textures\\MinimapIcon_v1.png"
-- Badge stays proportional to the icon, not a fixed size - same ratio
-- Reins/Compendium use for their own floating-icon badges.
local BADGE_RATIO = 22 / 64

local icon
local DEFAULT_POS = { x = 250, y = 260 }

-- Every appearance in the to-do list that matches the zone you're standing
-- in right now - not just the first one. Reuses the exact same to-do/zone-
-- matching MainTracker itself filters on (its Zone tab), so the icon can
-- never disagree with what the tracker would show. Both the glow condition
-- and the badge count come from this one list, so they can't disagree with
-- each other either.
local function ZoneEntries()
    local todo = Data:GetTodoList()
    local zoneNames = Data:CurrentZoneNames()
    local matches = {}
    for i = 1, #todo do
        if Data:MatchesCurrentZone(todo[i], zoneNames) then
            matches[#matches + 1] = todo[i]
        end
    end
    return matches
end

local function BuildIcon()
    if icon then return icon end

    local f = CreateFrame("Button", "XalsArmoireZoneAlertIcon", UIParent)
    f:SetSize(ICON_SIZE, ICON_SIZE)
    f:SetFrameStrata("MEDIUM")
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    -- Scale first, then position - SetPoint offsets are in the frame's own
    -- scaled units, so applying scale afterward shifted the icon off the
    -- spot it was saved at.
    local scale = type(XalsArmoireDB) == "table" and XalsArmoireDB.zoneIconScale or nil
    f:SetScale(scale or 1.0)

    -- A saved spot is { point, relPoint, x, y }. An older save is just
    -- { x, y } measured from the screen center - still honored.
    local pos = type(XalsArmoireDB) == "table" and XalsArmoireDB.zoneIconPos or nil
    if pos and pos.point then
        f:SetPoint(pos.point, UIParent, pos.relPoint, pos.x, pos.y)
    elseif pos and pos.x then
        f:SetPoint("CENTER", UIParent, "CENTER", pos.x, pos.y)
    else
        f:SetPoint("CENTER", UIParent, "CENTER", DEFAULT_POS.x, DEFAULT_POS.y)
    end

    -- No circular backing/border - just the bare art, glow behind it,
    -- additive-blended so it reads as light rather than a flat colored
    -- shape - same technique as Reins.
    local glow = f:CreateTexture(nil, "BACKGROUND")
    glow:SetTexture("Interface\\Cooldown\\star4")
    glow:SetBlendMode("ADD")
    glow:SetSize(ICON_SIZE * 2.4, ICON_SIZE * 2.4)
    glow:SetPoint("CENTER")
    glow:SetVertexColor(Brand.HEADER_COLOR[1], Brand.HEADER_COLOR[2], Brand.HEADER_COLOR[3])
    f.glow = glow

    local glowAnim = glow:CreateAnimationGroup()
    glowAnim:SetLooping("BOUNCE")
    local glowAlpha = glowAnim:CreateAnimation("Alpha")
    glowAlpha:SetFromAlpha(0.35)
    glowAlpha:SetToAlpha(0.85)
    glowAlpha:SetDuration(1.1)
    glowAlpha:SetSmoothing("IN_OUT")
    f.glowAnim = glowAnim

    local tex = f:CreateTexture(nil, "ARTWORK")
    tex:SetAllPoints()
    tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    tex:SetTexture(ICON_PATH)

    -- Zone appearance count badge.
    local badgeSize = math.floor(ICON_SIZE * BADGE_RATIO + 0.5)
    local badgeRing = f:CreateTexture(nil, "OVERLAY", nil, 1)
    badgeRing:SetTexture("Interface\\COMMON\\Indicator-Gray")
    badgeRing:SetSize(badgeSize + 4, badgeSize + 4)
    badgeRing:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 4, -4)
    badgeRing:SetVertexColor(Brand.BG[1], Brand.BG[2], Brand.BG[3])
    f.badgeRing = badgeRing

    local badge = f:CreateTexture(nil, "OVERLAY", nil, 2)
    badge:SetTexture("Interface\\COMMON\\Indicator-Gray")
    badge:SetSize(badgeSize, badgeSize)
    badge:SetPoint("CENTER", badgeRing, "CENTER", 0, 0)
    badge:SetVertexColor(Brand.HEADER_COLOR[1], Brand.HEADER_COLOR[2], Brand.HEADER_COLOR[3])
    f.badge = badge

    local badgeText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    badgeText:SetPoint("CENTER", badge, "CENTER", 0, 0)
    badgeText:SetTextColor(Brand.ON_ACCENT[1], Brand.ON_ACCENT[2], Brand.ON_ACCENT[3], 1)
    badge.text = badgeText

    f:SetScript("OnDragStart", function(self) self:StartMoving() end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        if type(XalsArmoireDB) == "table" then
            local point, _, relPoint, x, y = self:GetPoint()
            XalsArmoireDB.zoneIconPos = { point = point, relPoint = relPoint, x = x, y = y }
        end
    end)

    f:SetScript("OnClick", function(self, button)
        if button == "RightButton" then
            -- Opens straight on the Zone tab, not just the tracker generally
            -- - the icon only ever showed because THIS zone has something,
            -- so that's what right-clicking it should actually show. Same
            -- change made on Reins' own zone alert icon (2026-09-29).
            addonTable.MainTracker:ShowZoneOnly()
        end
        -- LeftButton deliberately does nothing right now.
    end)

    f:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText("Xal's Armoire", Brand.HEADER_COLOR[1], Brand.HEADER_COLOR[2], Brand.HEADER_COLOR[3])
        local entries = ZoneEntries()
        if #entries == 1 then
            GameTooltip:AddLine((entries[1].name or "Something") .. " is here", 1, 1, 1)
        elseif #entries > 1 then
            GameTooltip:AddLine(#entries .. " appearances are here", 1, 1, 1)
        end
        GameTooltip:AddLine("|cffffffff" .. Data:TotalRemainingCount() .. "|r still on your to-do list")
        GameTooltip:AddLine("|cff999999Right-click:|r open the tracker")
        GameTooltip:Show()
    end)
    f:SetScript("OnLeave", function() GameTooltip:Hide() end)

    icon = f
    return f
end

-- The player can turn this icon off entirely from Settings, same idea as the
-- minimap button's own show/hide checkbox. Defaults to shown.
local function IsEnabled()
    return not (type(XalsArmoireDB) == "table" and XalsArmoireDB.zoneIconHide)
end

-- Only ever shows while THIS zone genuinely has something - no idle state,
-- no reason to keep it on screen otherwise.
function Alert:UpdateVisibility()
    if XalsKeep then
        if icon then icon:Hide() end
        XalsKeep:ZoneUpdated()
        return
    end

    local zoneEntries = IsEnabled() and ZoneEntries() or {}
    local hasZoneEntry = #zoneEntries > 0

    if not hasZoneEntry then
        if icon then icon:Hide() end
        return
    end

    local f = BuildIcon()
    f:Show()
    f.glow:Show()
    if not f.glowAnim:IsPlaying() then f.glowAnim:Play() end
    f.badge:Show()
    f.badgeRing:Show()
    f.badge.text:SetText(tostring(#zoneEntries))
end

-- Backing the Settings checkbox.
function Alert:SetShown(shown)
    if type(XalsArmoireDB) == "table" then
        XalsArmoireDB.zoneIconHide = not shown
    end
    Alert:UpdateVisibility()
end

-- Backing the Settings size slider. Takes effect live - just a frame scale,
-- no rebuild needed.
function Alert:ApplyScale()
    if not icon then return end
    local scale = type(XalsArmoireDB) == "table" and XalsArmoireDB.zoneIconScale or nil
    icon:SetScale(scale or 1.0)
end

-- Backing the Settings "Reset icon position" link - the way back when a
-- dragged-off-screen or forgotten position leaves the icon impossible to find.
function Alert:ResetPosition()
    if type(XalsArmoireDB) == "table" then
        XalsArmoireDB.zoneIconPos = nil
    end
    if icon then
        icon:ClearAllPoints()
        icon:SetPoint("CENTER", UIParent, "CENTER", DEFAULT_POS.x, DEFAULT_POS.y)
    end
end

-- Call once from Engine's Init, after the collection has been built AND
-- resolved - the zone match needs entry.place, which only exists once
-- ResolveAll has actually run. Unlike the tracker window (which triggers
-- its own resolve on open), nothing else guarantees that happens if the
-- player never opens a window this session, so this module has to kick
-- it off itself.
local initialized = false

-- Xal's Keep installed: the Keep's rook is the one zone alert for the whole
-- collection suite. This icon never shows; the rook asks this count instead
-- (zero until the collection has been resolved, same as this icon waits).
if XalsKeep and XalsKeep.RegisterZoneCount then
    XalsKeep:RegisterZoneCount("armoire", function()
        return initialized and #ZoneEntries() or 0
    end)
end

-- After a skin change: recolors the icon that already exists (the glow, the
-- badge and the badge's number all take the skin's accent).
function Alert:ApplySkin()
    if not icon then return end
    icon.glow:SetVertexColor(Brand.HEADER_COLOR[1], Brand.HEADER_COLOR[2], Brand.HEADER_COLOR[3])
    icon.badgeRing:SetVertexColor(Brand.BG[1], Brand.BG[2], Brand.BG[3])
    icon.badge:SetVertexColor(Brand.HEADER_COLOR[1], Brand.HEADER_COLOR[2], Brand.HEADER_COLOR[3])
    icon.badge.text:SetTextColor(Brand.ON_ACCENT[1], Brand.ON_ACCENT[2], Brand.ON_ACCENT[3], 1)
end

function Alert:Init()
    Data:Ensure()
    initialized = true
    Alert:UpdateVisibility()
    -- Entries only count once resolved; start that pass now. ResolveAll
    -- re-runs UpdateVisibility when it finishes. It used to wait on a one-shot
    -- "finished" callback here, which a rescan in the middle of the pass (common
    -- at login) orphaned - the icon then never appeared at all.
    Data:ResolveAll()
end
local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
frame:RegisterEvent("ZONE_CHANGED")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("TRANSMOG_COLLECTION_SOURCE_ADDED")
frame:SetScript("OnEvent", function(_, event)
    if not initialized then return end
    if event == "PLAYER_ENTERING_WORLD" then
        -- Logging in or reloading fires none of the zone events, and the zone
        -- text can still be empty on the first check - so look again once the
        -- loading screen is over.
        C_Timer.After(1, function() Alert:UpdateVisibility() end)
    end
    Alert:UpdateVisibility()
end)
