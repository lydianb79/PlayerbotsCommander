-- Playerbots Commander - compact HUD
--
--  [All][T][H][D][M][R]            [P]   <- scope (who receives commands), P = full panel
--  -> Tanks (2)                           <- current scope
--  (follow)(stay)(attack)(tank)(flee)(summon)(burn)(hold)   <- actions for the scope
--  [T Tankbot][H Healbot][M Rogue]...     <- roster tiles (click = select bot)
--  < Anub'Rekhan >                        <- encounter strip (only inside instances)
--  tip text
--  [Face away][Kite][Kill add]...         <- tactic buttons (left = do, right = undo)

local PBC = PBC
local SetSize = PBC.SetSize

local W = 236
local PAD = 6

local SCOPE_BUTTONS = { "TANK", "HEALER", "DPS", "MELEE", "RANGED" }

local ACTIONS = {
    { "Follow", "follow", "Interface\\Icons\\Ability_Rogue_Sprint", "Follow you." },
    { "Stay", "stay", "Interface\\Icons\\Spell_Nature_TimeStop", "Stay where they are." },
    { "Attack", "attack", "Interface\\Icons\\Ability_DualWield", "Attack your target." },
    { "Tank attack", "tank attack", "Interface\\Icons\\Ability_Warrior_DefensiveStance", "Tanks in the scope attack (taunt) your target." },
    { "Flee", "flee", "Interface\\Icons\\Ability_Rogue_Feint", "Stop fighting and follow you (sets passive; use Resume to fight again)." },
    { "Resume", "co -passive", "Interface\\Icons\\Ability_Warrior_Charge", "Remove passive (after Flee / Hold) so they fight again." },
    { "Summon", "summon", "Interface\\Icons\\Spell_Shadow_Twilight", "Teleport them to you." },
    { "Max DPS", "max dps", "Interface\\Icons\\Spell_Nature_Bloodlust", "Use all damage cooldowns." },
}

local hud

---------------------------------------------------------------------------
-- small widgets
---------------------------------------------------------------------------

local function IconButton(parent, size, icon)
    local b = CreateFrame("Button", nil, parent)
    SetSize(b, size, size)
    local t = b:CreateTexture(nil, "ARTWORK")
    t:SetAllPoints()
    t:SetTexture(icon)
    t:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.icon = t
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    local push = b:CreateTexture(nil, "OVERLAY")
    push:SetAllPoints()
    push:SetTexture("Interface\\Buttons\\UI-Quickslot-Depress")
    b:SetPushedTexture(push)
    local sel = b:CreateTexture(nil, "OVERLAY")
    sel:SetPoint("TOPLEFT", -3, 3)
    sel:SetPoint("BOTTOMRIGHT", 3, -3)
    sel:SetTexture("Interface\\Buttons\\CheckButtonHilight")
    sel:SetBlendMode("ADD")
    sel:Hide()
    b.sel = sel
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    return b
end

local TILE_BACKDROP = {
    bgFile = "Interface\\Buttons\\WHITE8X8",
    edgeFile = "Interface\\Buttons\\WHITE8X8",
    edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 },
}

local function TextButton(parent, w, h)
    local b = CreateFrame("Button", nil, parent)
    SetSize(b, w, h)
    b:SetBackdrop(TILE_BACKDROP)
    b:SetBackdropColor(0.1, 0.1, 0.1, 0.8)
    b:SetBackdropBorderColor(0.3, 0.3, 0.3, 1)
    b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    local icon = b:CreateTexture(nil, "ARTWORK")
    SetSize(icon, h - 4, h - 4)
    icon:SetPoint("LEFT", 2, 0)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    b.icon = icon
    local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    t:SetPoint("LEFT", icon, "RIGHT", 3, 0)
    t:SetPoint("RIGHT", -2, 0)
    t:SetJustifyH("LEFT")
    b.text = t
    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    return b
end

---------------------------------------------------------------------------
-- bot context menu (also used by the panel)
---------------------------------------------------------------------------

function PBC:ShowBotMenu(name)
    local w = function(cmd) return function() PBC:Whisper(name, cmd) end end
    local role = function(r) return function() PBC:SetRole(name, r) end end
    local current, source = self:GetRole(name)
    self:ShowMenu("cursor", name .. "  (" .. self.RoleInfo[current].label .. ", " .. source .. ")", {
        { "Role: Tank", role("TANK") },
        { "Role: Healer", role("HEALER") },
        { "Role: Melee DPS", role("MELEE") },
        { "Role: Ranged DPS", role("RANGED") },
        { "Role: auto-detect", function() PBC:SetRole(name, nil); PBC:QueryStrategies("co", name) end },
        { "Make main tank", function() PBC:SetMainTank(name) end },
        { "Follow", w("follow") },
        { "Stay", w("stay") },
        { "Attack my target", w("attack") },
        { "Summon", w("summon") },
        { "Who / spec", w("who") },
        { "Query combat strategies", function() PBC:QueryStrategies("co", name) end },
        { "Save to roster favorites", function() PBC:AddFavorite(name) end },
        { "Log out bot", function() PBC:ServerCommand(".playerbots bot remove " .. name) end },
    })
end

---------------------------------------------------------------------------
-- HUD construction
---------------------------------------------------------------------------

function PBC:InitHUD()
    hud = CreateFrame("Frame", "PBCHUD", UIParent)
    SetSize(hud, W, 80)
    hud:SetPoint("LEFT", UIParent, "LEFT", 20, 80)
    hud:SetBackdrop(self.PANEL_BACKDROP)
    hud:SetBackdropColor(0, 0, 0, 0.65)
    hud:SetBackdropBorderColor(0.6, 0.6, 0.6, 0.8)
    hud:SetFrameStrata("MEDIUM")
    hud:SetClampedToScreen(true)
    hud:EnableMouse(true)
    hud:SetMovable(true)
    hud:RegisterForDrag("LeftButton")
    hud:SetScript("OnDragStart", function(f) if not PBC.db.hudLocked then f:StartMoving() end end)
    hud:SetScript("OnDragStop", function(f)
        f:StopMovingOrSizing()
        PBC:SavePosition(f, "hudPos")
    end)
    self:RestorePosition(hud, "hudPos")
    hud:SetScale(self.db.hudScale or 1)
    self.hud = hud

    -- Scope row
    local all = CreateFrame("Button", nil, hud, "UIPanelButtonTemplate")
    SetSize(all, 34, 22)
    all:SetText("All")
    all:SetPoint("TOPLEFT", PAD, -PAD)
    all:SetScript("OnClick", function() PBC:SelectScope("all") end)
    PBC.AddTooltip(all, "Whole group", "Commands go to every bot (party/raid chat).")
    hud.allButton = all

    hud.scopeButtons = {}
    local x = PAD + 38
    for _, role in ipairs(SCOPE_BUTTONS) do
        local info = self.RoleInfo[role]
        local b = IconButton(hud, 22, info.tex)
        if info.coords then b.icon:SetTexCoord(unpack(info.coords)) end
        b:SetPoint("TOPLEFT", x, -PAD)
        local count = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
        count:SetPoint("BOTTOMRIGHT", 2, -2)
        b.count = count
        b.role = role
        b:SetScript("OnClick", function(_, button)
            PBC:SelectScope("role", role, IsShiftKeyDown())
        end)
        b:SetScript("OnEnter", function(btn)
            GameTooltip:SetOwner(btn, "ANCHOR_TOP")
            GameTooltip:SetText(info.plural, 1, 1, 1)
            local names = PBC:ResolveScope({ roles = { [role] = true } })
            GameTooltip:AddLine(#names > 0 and table.concat(names, ", ") or "none", 0.8, 0.8, 0.8, true)
            GameTooltip:AddLine("Click: send commands only to " .. info.plural:lower() .. ".", 0.9, 0.82, 0.3, true)
            GameTooltip:AddLine("Shift-click: add/remove from the selection.", 0.9, 0.82, 0.3, true)
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        hud.scopeButtons[role] = b
        x = x + 26
    end

    local panel = IconButton(hud, 20, "Interface\\Icons\\INV_Misc_Note_01")
    panel:SetPoint("TOPRIGHT", -PAD, -PAD - 1)
    panel:SetScript("OnClick", function(_, button)
        if button == "RightButton" then
            PBC.db.showRoster = not PBC.db.showRoster
            PBC:RefreshHUD()
        else
            PBC:Toggle()
        end
    end)
    PBC.AddTooltip(panel, "Playerbots Commander", "Left-click: full panel (roles, strategies, roster, tactics).\nRight-click: show/hide bot tiles.\nDrag the HUD's border to move it.")

    hud.scopeText = hud:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hud.scopeText:SetPoint("TOPLEFT", PAD + 2, -PAD - 26)
    hud.scopeText:SetPoint("RIGHT", -PAD, 0)
    hud.scopeText:SetJustifyH("LEFT")

    -- Action row
    hud.actions = {}
    for i, a in ipairs(ACTIONS) do
        local b = IconButton(hud, 24, a[3])
        b:SetPoint("TOPLEFT", PAD + (i - 1) * 28, -PAD - 40)
        b:SetScript("OnClick", function(_, button)
            if button == "RightButton" then
                PBC:SendGroup(a[2])        -- right-click always reaches everyone
            else
                PBC:SendScope(a[2])
            end
        end)
        b:SetScript("OnEnter", function(btn)
            GameTooltip:SetOwner(btn, "ANCHOR_TOP")
            GameTooltip:SetText(a[1], 1, 1, 1)
            GameTooltip:AddLine(a[4], 0.9, 0.82, 0.3, true)
            GameTooltip:AddLine("Left: " .. PBC:ScopeLabel() .. "   Right: everyone", 0.7, 0.85, 1, true)
            GameTooltip:AddLine("Sends: " .. a[2], 0.5, 0.5, 0.5)
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        hud.actions[i] = b
    end

    -- Roster tiles container
    hud.tiles = {}
    hud.tileFrame = CreateFrame("Frame", nil, hud)
    hud.tileFrame:SetPoint("TOPLEFT", PAD, 0)
    SetSize(hud.tileFrame, W - 2 * PAD, 1)

    -- Encounter strip
    local enc = CreateFrame("Frame", nil, hud)
    SetSize(enc, W - 2 * PAD, 1)
    hud.enc = enc

    local prev = CreateFrame("Button", nil, enc)
    SetSize(prev, 18, 18)
    prev:SetPoint("TOPLEFT", 0, 0)
    prev:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-PrevPage-Up")
    prev:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-PrevPage-Down")
    prev:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    prev:SetScript("OnClick", function() PBC:SetBossIndex((PBC.currentBossIndex or 1) - 1) end)

    local nxt = CreateFrame("Button", nil, enc)
    SetSize(nxt, 18, 18)
    nxt:SetPoint("TOPRIGHT", 0, 0)
    nxt:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
    nxt:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Down")
    nxt:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
    nxt:SetScript("OnClick", function() PBC:SetBossIndex((PBC.currentBossIndex or 0) + 1) end)

    local bossBtn = CreateFrame("Button", nil, enc)
    bossBtn:SetPoint("TOPLEFT", prev, "TOPRIGHT", 2, 0)
    bossBtn:SetPoint("BOTTOMRIGHT", nxt, "BOTTOMLEFT", -2, 0)
    bossBtn:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    local bossText = bossBtn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    bossText:SetAllPoints()
    bossText:SetJustifyH("CENTER")
    enc.bossText = bossText
    bossBtn:SetScript("OnClick", function(btn)
        local inst = PBC.currentInstance
        if not inst then return end
        local items = {}
        for i, boss in ipairs(inst.bosses) do
            items[#items + 1] = { boss.name, function() PBC:SetBossIndex(i) end }
        end
        PBC:ShowMenu(btn, inst.key, items)
    end)
    bossBtn:SetScript("OnEnter", function(btn)
        local inst = PBC.currentInstance
        if not inst then return end
        GameTooltip:SetOwner(btn, "ANCHOR_TOP")
        GameTooltip:SetText(inst.key, 1, 1, 1)
        local strat = PBC:GetInstanceStrategy(inst)
        if strat then
            GameTooltip:AddLine("Bots auto-apply the instance strategy '" .. strat .. "'.", 0.3, 1, 0.3, true)
        else
            GameTooltip:AddLine("No built-in bot strategy for this instance; use the tactic buttons.", 0.9, 0.6, 0.3, true)
        end
        GameTooltip:AddLine("Click: pick a boss. The boss is also picked automatically when you target it.", 0.9, 0.82, 0.3, true)
        GameTooltip:Show()
    end)
    bossBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local tip = enc:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    tip:SetPoint("TOPLEFT", 0, -20)
    tip:SetWidth(W - 2 * PAD)
    tip:SetJustifyH("LEFT")
    tip:SetJustifyV("TOP")
    enc.tip = tip

    enc.tactics = {}

    if self.db.showHUD then hud:Show() else hud:Hide() end
    self:RefreshHUD()
end

function PBC:SetHUDShown(show)
    self.db.showHUD = show and true or false
    if not hud then return end
    if show then hud:Show() else hud:Hide() end
end

function PBC:SetHUDScale(scale)
    self.db.hudScale = scale
    if hud then hud:SetScale(scale) end
end

---------------------------------------------------------------------------
-- Refresh
---------------------------------------------------------------------------

local function ScopeHas(kind, value)
    local s = PBC.scope
    if PBC:ScopeIsAll(s) then return false end
    local bucket = kind == "role" and s.roles or s.names
    return bucket and bucket[value] and true or false
end

local function RefreshTiles(y)
    local tf = hud.tileFrame
    if not PBC.db.showRoster then
        tf:Hide()
        return y
    end
    local roster = PBC:GetRoster()
    if #roster == 0 then
        tf:Hide()
        return y
    end
    tf:Show()
    tf:ClearAllPoints()
    tf:SetPoint("TOPLEFT", PAD, y)

    local cols, tw, th, gap = 3, 72, 16, 2
    for i, m in ipairs(roster) do
        local t = hud.tiles[i]
        if not t then
            t = TextButton(tf, tw, th)
            t.icon:SetTexture("Interface\\LFGFrame\\UI-LFG-ICON-PORTRAITROLES")
            t:SetScript("OnClick", function(btn, button)
                if button == "RightButton" then
                    PBC:ShowBotMenu(btn.botName)
                else
                    PBC:SelectScope("name", btn.botName, IsShiftKeyDown())
                end
            end)
            t:SetScript("OnEnter", function(btn)
                local role, source = PBC:GetRole(btn.botName)
                GameTooltip:SetOwner(btn, "ANCHOR_TOP")
                GameTooltip:SetText(btn.botName, 1, 1, 1)
                GameTooltip:AddLine(PBC.RoleInfo[role].label .. " (" .. source .. ")" ..
                    (btn.botName == PBC:GetMainTank() and ", main tank" or ""), 0.8, 0.8, 0.8)
                GameTooltip:AddLine("Click: command only this bot. Shift-click: add to selection.", 0.9, 0.82, 0.3, true)
                GameTooltip:AddLine("Right-click: set role / main tank / actions.", 0.9, 0.82, 0.3, true)
                GameTooltip:Show()
            end)
            t:SetScript("OnLeave", function() GameTooltip:Hide() end)
            hud.tiles[i] = t
        end
        t.botName = m.name
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        t:ClearAllPoints()
        t:SetPoint("TOPLEFT", col * (tw + gap), -row * (th + gap))

        local info = PBC.RoleInfo[m.role]
        if info.coords then
            t.icon:SetTexture(info.tex)
            t.icon:SetTexCoord(unpack(info.coords))
        else
            t.icon:SetTexture(info.tex)
            t.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        end
        local label = m.name
        if m.mainTank then label = "|cffffd100*|r" .. label end
        t.text:SetText(label)
        local cc = m.class and RAID_CLASS_COLORS[m.class]
        if cc then t.text:SetTextColor(cc.r, cc.g, cc.b) else t.text:SetTextColor(1, 1, 1) end

        local unit = m.unit
        local dead = unit and UnitIsDeadOrGhost(unit)
        t:SetBackdropColor(dead and 0.4 or 0.1, 0.1, 0.1, 0.8)
        if ScopeHas("name", m.name) then
            t:SetBackdropBorderColor(1, 0.82, 0, 1)
        else
            t:SetBackdropBorderColor(0.3, 0.3, 0.3, 1)
        end
        t:Show()
    end
    for i = #roster + 1, #hud.tiles do hud.tiles[i]:Hide() end
    local rows = math.ceil(#roster / cols)
    tf:SetHeight(rows * (th + gap))
    return y - rows * (th + gap) - 4
end

local function RefreshEncounter(y)
    local enc = hud.enc
    local inst = PBC.currentInstance
    local boss = PBC:GetCurrentBoss()
    if not PBC.db.showEncounter or not inst or not boss then
        enc:Hide()
        return y
    end
    enc:Show()
    enc:ClearAllPoints()
    enc:SetPoint("TOPLEFT", PAD, y)
    enc.bossText:SetText(boss.name)
    enc.tip:SetText(boss.tip or "")
    local tipH = math.ceil(enc.tip:GetStringHeight()) + 4

    local cols, bw, bh, gap = 3, 72, 18, 2
    local ty = -20 - tipH
    for i, key in ipairs(boss.tactics or {}) do
        local b = enc.tactics[i]
        if not b then
            b = TextButton(enc, bw, bh)
            b:SetScript("OnClick", function(btn, button) PBC:RunTactic(btn.key, button == "RightButton") end)
            b:SetScript("OnEnter", function(btn) PBC:TacticTooltip(btn, btn.key) end)
            b:SetScript("OnLeave", function() GameTooltip:Hide() end)
            enc.tactics[i] = b
        end
        local t = PBC.Tactics[key]
        b.key = key
        b.icon:SetTexture(t and t.icon or "Interface\\Icons\\INV_Misc_QuestionMark")
        b.text:SetText(t and t.label or key)
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:ClearAllPoints()
        b:SetPoint("TOPLEFT", col * (bw + gap), ty - row * (bh + gap))
        b:Show()
    end
    local n = #(boss.tactics or {})
    for i = n + 1, #enc.tactics do enc.tactics[i]:Hide() end
    local h = 20 + tipH + math.ceil(n / cols) * (bh + gap)
    enc:SetHeight(h)
    return y - h - 2
end

function PBC:RefreshHUD()
    if not hud then return end
    -- scope buttons
    local isAll = self:ScopeIsAll()
    if isAll then hud.allButton:LockHighlight() else hud.allButton:UnlockHighlight() end
    for role, b in pairs(hud.scopeButtons) do
        if ScopeHas("role", role) then b.sel:Show() else b.sel:Hide() end
        local c = self:CountRole(role)
        b.count:SetText(c > 0 and c or "")
        if c == 0 then b.icon:SetVertexColor(0.4, 0.4, 0.4) else b.icon:SetVertexColor(1, 1, 1) end
    end
    local n = #self:ResolveScope()
    hud.scopeText:SetText("|cff888888to:|r " .. self:ScopeLabel() .. " |cff888888(" .. n .. ")|r")

    local y = -PAD - 40 - 28
    y = RefreshTiles(y)
    y = RefreshEncounter(y)
    hud:SetHeight(-y + PAD - 2)
end

---------------------------------------------------------------------------
-- Change notifications from Core / Roles / Encounters
---------------------------------------------------------------------------

function PBC:OnScopeChanged()
    self:RefreshHUD()
    if self.RefreshPanel then self:RefreshPanel() end
end

function PBC:OnRolesChanged()
    self:RefreshHUD()
    if self.RefreshPanel then self:RefreshPanel() end
end

function PBC:OnEncounterChanged()
    self:RefreshHUD()
    if self.RefreshPanel then self:RefreshPanel() end
end

-- keep "dead" tint current (throttled: at most one refresh per second)
local healthPending = false
PBC:On("UNIT_HEALTH", function(_, unit)
    if healthPending then return end
    if hud and hud:IsShown() and PBC.db and PBC.db.showRoster and unit and (unit:find("^party") or unit:find("^raid")) then
        healthPending = true
        PBC:After("hudhealth", 1, function()
            healthPending = false
            PBC:RefreshHUD()
        end)
    end
end)
