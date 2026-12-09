-- Playerbots Commander - main panel

local PBC = PBC

local function SetSize(f, w, h)
    f:SetWidth(w)
    f:SetHeight(h)
end
PBC.SetSize = SetSize

local PANEL_BACKDROP = {
    bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
    edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
    tile = true, tileSize = 16, edgeSize = 16,
    insets = { left = 4, right = 4, top = 4, bottom = 4 },
}
PBC.PANEL_BACKDROP = PANEL_BACKDROP

---------------------------------------------------------------------------
-- Widget helpers
---------------------------------------------------------------------------

function PBC.AddTooltip(frame, title, text)
    frame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(title, 1, 1, 1)
        if text then GameTooltip:AddLine(text, 0.9, 0.82, 0.3, true) end
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

function PBC:CreateButton(parent, text, w, h, onClick, tipTitle, tipText)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    SetSize(b, w, h or 22)
    b:SetText(text)
    if onClick then b:SetScript("OnClick", onClick) end
    if tipTitle then PBC.AddTooltip(b, tipTitle, tipText) end
    return b
end

function PBC:CreateCheck(parent, label, onClick)
    local cb = CreateFrame("CheckButton", nil, parent)
    SetSize(cb, 22, 22)
    cb:SetNormalTexture("Interface\\Buttons\\UI-CheckBox-Up")
    cb:SetPushedTexture("Interface\\Buttons\\UI-CheckBox-Down")
    cb:SetHighlightTexture("Interface\\Buttons\\UI-CheckBox-Highlight", "ADD")
    cb:SetCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check")
    local t = cb:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    t:SetPoint("LEFT", cb, "RIGHT", 2, 0)
    t:SetText(label)
    cb.label = t
    if onClick then cb:SetScript("OnClick", onClick) end
    return cb
end

function PBC:CreateEditBox(name, parent, width, onEnter)
    local eb = CreateFrame("EditBox", name, parent, "InputBoxTemplate")
    SetSize(eb, width, 20)
    eb:SetAutoFocus(false)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    if onEnter then
        eb:SetScript("OnEnterPressed", function(self) onEnter(self) end)
    else
        eb:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    end
    return eb
end

function PBC:CreateLabel(parent, text, font)
    local fs = parent:CreateFontString(nil, "OVERLAY", font or "GameFontNormal")
    fs:SetText(text)
    fs:SetJustifyH("LEFT")
    return fs
end

-- Dropdown menu shown at the cursor/anchor. items = { { label, func }, ... }
local menuFrame
function PBC:ShowMenu(anchor, title, items)
    if not menuFrame then
        menuFrame = CreateFrame("Frame", "PBCMenuFrame", UIParent, "UIDropDownMenuTemplate")
    end
    local menu = {}
    if title then menu[#menu + 1] = { text = title, isTitle = true, notCheckable = true } end
    for _, it in ipairs(items) do
        menu[#menu + 1] = { text = it[1], func = it[2], notCheckable = true }
    end
    EasyMenu(menu, menuFrame, anchor, 0, 0, "MENU")
end

-- Simple scrollable list. items = { { text, selected, color, tooltip, onClick, onRightClick } }
function PBC:CreateList(name, parent, width, height)
    local sf = CreateFrame("ScrollFrame", name, parent, "UIPanelScrollFrameTemplate")
    SetSize(sf, width, height)
    local child = CreateFrame("Frame", nil, sf)
    SetSize(child, width, height)
    sf:SetScrollChild(child)

    local list = { frame = sf, child = child, rows = {}, rowHeight = 18 }

    function list:SetItems(items)
        for i, item in ipairs(items) do
            local row = self.rows[i]
            if not row then
                row = CreateFrame("Button", nil, self.child)
                SetSize(row, width, self.rowHeight)
                row:SetPoint("TOPLEFT", 0, -(i - 1) * self.rowHeight)
                row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

                local hl = row:CreateTexture(nil, "HIGHLIGHT")
                hl:SetAllPoints()
                hl:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
                hl:SetBlendMode("ADD")

                local sel = row:CreateTexture(nil, "BACKGROUND")
                sel:SetAllPoints()
                sel:SetTexture(0.2, 0.55, 1, 0.35)
                row.sel = sel

                local t = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                t:SetPoint("LEFT", 4, 0)
                t:SetPoint("RIGHT", -4, 0)
                t:SetJustifyH("LEFT")
                row.text = t

                row:SetScript("OnClick", function(r, button)
                    local it = r.item
                    if not it then return end
                    if button == "RightButton" then
                        if it.onRightClick then it.onRightClick() end
                    elseif it.onClick then
                        it.onClick()
                    end
                end)
                row:SetScript("OnEnter", function(r)
                    if r.item and r.item.tooltip then
                        GameTooltip:SetOwner(r, "ANCHOR_RIGHT")
                        GameTooltip:SetText(r.item.tooltip, 1, 1, 1, 1, true)
                        GameTooltip:Show()
                    end
                end)
                row:SetScript("OnLeave", function() GameTooltip:Hide() end)
                self.rows[i] = row
            end
            row.item = item
            row.text:SetText(item.text)
            local c = item.color
            if c then row.text:SetTextColor(c.r, c.g, c.b) else row.text:SetTextColor(1, 1, 1) end
            if item.selected then row.sel:Show() else row.sel:Hide() end
            row:Show()
        end
        for i = #items + 1, #self.rows do
            self.rows[i]:Hide()
            self.rows[i].item = nil
        end
        self.child:SetHeight(math.max(#items * self.rowHeight, 1))
        self.frame:UpdateScrollChildRect()
    end

    return list
end

---------------------------------------------------------------------------
-- Main frame
---------------------------------------------------------------------------

function PBC:Toggle()
    if not self.frame then return end
    if self.frame:IsShown() then self.frame:Hide() else self.frame:Show() end
end

function PBC:UpdateStatus()
    if not self.statusText then return end
    if not self:IsInGroup() then
        self.statusText:SetText("|cffff6666Not in a group|r - add bots on the Roster tab")
        return
    end
    local how
    if self:ScopeIsAll() then
        how = (GetNumRaidMembers() > 0) and "raid chat" or "party chat"
    elseif self.db.useFilters and self:ScopeToFilters(self.scope) then
        how = "role filter " .. table.concat(self:ScopeToFilters(self.scope), " ")
    else
        how = "whisper x" .. #self:ResolveScope()
    end
    self.statusText:SetText("Sending to: |cffffffff" .. self:ScopeLabel() .. "|r  |cff888888(" .. how .. ")|r")
end

local PANEL_SCOPES = { "TANK", "MT", "OT", "HEALER", "DPS", "MELEE", "RANGED" }

-- Left list: whole group, role groups, then each bot.
function PBC:RefreshTargets()
    if not self.targetList then return end
    local items = {
        {
            text = "Whole group",
            color = { r = 0.3, g = 1, b = 0.3 },
            selected = self:ScopeIsAll(),
            tooltip = "Every bot obeys (party/raid chat).",
            onClick = function() PBC:SelectScope("all") end,
        },
    }
    local scope = self.scope
    for _, role in ipairs(PANEL_SCOPES) do
        local info = self.RoleInfo[role]
        local c = self:CountRole(role)
        items[#items + 1] = {
            text = "  " .. info.plural .. " |cff888888(" .. c .. ")|r",
            color = { r = info.color[1], g = info.color[2], b = info.color[3] },
            selected = (not self:ScopeIsAll()) and scope.roles and scope.roles[role],
            tooltip = "Commands go only to " .. info.plural:lower() .. ".\nShift-click: add/remove from the selection.",
            onClick = function() PBC:SelectScope("role", role, IsShiftKeyDown()) end,
        }
    end
    for _, m in ipairs(self:GetRoster()) do
        local cc = m.class and RAID_CLASS_COLORS[m.class]
        local short = self.RoleInfo[m.role].short
        items[#items + 1] = {
            text = "|cff888888[" .. short .. "]|r " .. (m.mainTank and "*" or "") .. m.name,
            color = cc and { r = cc.r, g = cc.g, b = cc.b } or nil,
            selected = (not self:ScopeIsAll()) and scope.names and scope.names[m.name],
            tooltip = m.name .. " - " .. self.RoleInfo[m.role].label .. " (" .. m.source .. ")" ..
                "\nClick: only this bot. Shift-click: add to selection.\nRight-click: role / main tank / actions.",
            onClick = function() PBC:SelectScope("name", m.name, IsShiftKeyDown()) end,
            onRightClick = function() PBC:ShowBotMenu(m.name) end,
        }
    end
    self.targetList:SetItems(items)
    self:UpdateStatus()
end

function PBC:RefreshPanel()
    if not self.frame or not self.frame:IsShown() then return end
    self:RefreshTargets()
    self:RefreshStrategies()
    if self.RefreshTacticsTab then self:RefreshTacticsTab() end
end

function PBC:SelectTab(index)
    for i, frame in ipairs(self.tabFrames) do
        if i == index then
            frame:Show()
            self.tabButtons[i]:LockHighlight()
        else
            frame:Hide()
            self.tabButtons[i]:UnlockHighlight()
        end
    end
    self.currentTab = index
end

function PBC:InitUI()
    local f = CreateFrame("Frame", "PlayerbotsCommanderFrame", UIParent)
    SetSize(f, 580, 470)
    f:SetPoint("CENTER")
    f:SetFrameStrata("HIGH")
    f:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 },
    })
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        PBC:SavePosition(self, "framePos")
    end)
    f:SetScript("OnShow", function() PBC:RefreshPanel() end)
    f:Hide()
    tinsert(UISpecialFrames, "PlayerbotsCommanderFrame")
    self.frame = f
    self:RestorePosition(f, "framePos")

    local header = f:CreateTexture(nil, "ARTWORK")
    header:SetTexture("Interface\\DialogFrame\\UI-DialogBox-Header")
    SetSize(header, 340, 64)
    header:SetPoint("TOP", 0, 12)
    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOP", header, "TOP", 0, -14)
    title:SetText("Playerbots Commander")

    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -6, -6)

    -- Left: scope selection
    local left = CreateFrame("Frame", nil, f)
    left:SetPoint("TOPLEFT", 16, -34)
    SetSize(left, 166, 418)
    left:SetBackdrop(PANEL_BACKDROP)
    left:SetBackdropColor(0, 0, 0, 0.5)

    local lbl = self:CreateLabel(left, "Send commands to:")
    lbl:SetPoint("TOPLEFT", 10, -10)

    self.targetList = self:CreateList("PBCTargetList", left, 124, 318)
    self.targetList.frame:SetPoint("TOPLEFT", 8, -28)

    local useTarget = self:CreateButton(left, "Use my target", 146, 22, function()
        local name = UnitName("target")
        if name and PBC:IsGroupMember(name) then
            PBC:SelectScope("name", name, IsShiftKeyDown())
        else
            PBC:Print("Your target is not a member of your group.")
        end
    end, "Use my target", "Select your current target (must be in your group).")
    useTarget:SetPoint("BOTTOM", 0, 36)

    local detect = self:CreateButton(left, "Detect roles", 146, 22, function()
        PBC:DetectAllRoles(false)
    end, "Detect roles", "Ask every bot for its combat strategies (co ?) and derive tank / healer / melee / ranged.\nManual roles (right-click a bot) always win.")
    detect:SetPoint("BOTTOM", 0, 10)

    -- Status line
    self.statusText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    self.statusText:SetPoint("BOTTOMLEFT", 192, 20)
    self.statusText:SetPoint("RIGHT", f, "RIGHT", -20, 0)
    self.statusText:SetJustifyH("LEFT")

    -- Tabs
    local tabNames = { "Commands", "Strategies", "Tactics", "Roster", "Options" }
    local builders = { self.BuildCommandsTab, self.BuildStrategiesTab, self.BuildTacticsTab, self.BuildRosterTab, self.BuildLogTab }
    self.tabFrames, self.tabButtons = {}, {}
    for i, name in ipairs(tabNames) do
        local b = self:CreateButton(f, name, 73, 22, function() PBC:SelectTab(i) end)
        b:SetPoint("TOPLEFT", 190 + (i - 1) * 75, -34)
        self.tabButtons[i] = b

        local content = CreateFrame("Frame", nil, f)
        content:SetPoint("TOPLEFT", 190, -64)
        SetSize(content, 372, 360)
        content:Hide()
        self.tabFrames[i] = content
        builders[i](self, content)
    end
    self:SelectTab(1)
end

---------------------------------------------------------------------------
-- Commands tab
---------------------------------------------------------------------------

function PBC:BuildCommandsTab(c)
    local y = 0
    local cols, bw, bh = 4, 90, 20
    for _, group in ipairs(self.CommandGroups) do
        local h = self:CreateLabel(c, group.title)
        h:SetPoint("TOPLEFT", 2, y)
        y = y - 15
        for i, cmd in ipairs(group.commands) do
            local col = (i - 1) % cols
            local row = math.floor((i - 1) / cols)
            local b = self:CreateButton(c, cmd[1], bw, bh, function() PBC:SendScope(cmd[2]) end,
                cmd[1], cmd[3] .. "\n|cff888888Sends: " .. cmd[2] .. "|r")
            b:SetPoint("TOPLEFT", col * (bw + 3), y - row * (bh + 2))
        end
        y = y - math.ceil(#group.commands / cols) * (bh + 2) - 4
    end

    local h = self:CreateLabel(c, "Tactics")
    h:SetPoint("TOPLEFT", 2, y)
    y = y - 15

    local formation = self:CreateButton(c, "Formation...", bw, bh, function(btn)
        local items = {}
        for _, name in ipairs(PBC.Formations) do
            items[#items + 1] = { name, function() PBC:SendScope("formation " .. name) end }
        end
        PBC:ShowMenu(btn, "Formation", items)
    end, "Formation", "How bots position themselves while following you.")
    formation:SetPoint("TOPLEFT", 0, y)

    local rti = self:CreateButton(c, "Attack icon...", bw, bh, function(btn)
        local items = {}
        for _, icon in ipairs(PBC.RaidIcons) do
            items[#items + 1] = { icon[1], function() PBC:SendScope("rti " .. icon[2]) end }
        end
        PBC:ShowMenu(btn, "Attack raid icon", items)
    end, "Attack icon", "Raid icon the bots focus (rti). Default skull.")
    rti:SetPoint("TOPLEFT", (bw + 3), y)

    local rticc = self:CreateButton(c, "CC icon...", bw, bh, function(btn)
        local items = {}
        for _, icon in ipairs(PBC.RaidIcons) do
            items[#items + 1] = { icon[1], function() PBC:SendScope("rti cc " .. icon[2]) end }
        end
        PBC:ShowMenu(btn, "Crowd-control raid icon", items)
    end, "CC icon", "Raid icon the bots crowd-control (rti cc). Default moon.")
    rticc:SetPoint("TOPLEFT", 2 * (bw + 3), y)

    local disperse = self:CreateButton(c, "Spread...", bw, bh, function(btn)
        local items = {}
        for _, d in ipairs({ 5, 8, 10, 15, 20 }) do
            items[#items + 1] = { d .. " yards", function() PBC:SendScope("disperse set " .. d) end }
        end
        items[#items + 1] = { "Off (stack)", function() PBC:SendScope("disperse disable") end }
        PBC:ShowMenu(btn, "Disperse distance", items)
    end, "Spread", "Keep a distance from other players (disperse set N / disperse disable).")
    disperse:SetPoint("TOPLEFT", 3 * (bw + 3), y)
    y = y - (bh + 8)

    local lbl = self:CreateLabel(c, "Custom command:")
    lbl:SetPoint("TOPLEFT", 2, y)
    y = y - 15

    local eb
    local function sendCustom()
        local text = PBC.Trim(eb:GetText())
        if text == "" then return end
        if text:sub(1, 1) == "." then PBC:ServerCommand(text) else PBC:SendScope(text) end
        eb:SetText("")
        eb:ClearFocus()
    end
    eb = self:CreateEditBox("PBCCustomCommandBox", c, 270, sendCustom)
    eb:SetPoint("TOPLEFT", 6, y)
    PBC.AddTooltip(eb, "Custom command",
        "Any playerbots chat command for the current scope, e.g. 'cast Flash Heal', 'focus heal +Tank', 'go x,y'.\nLines starting with '.' are sent as server commands.\nFilters work too: '@group2 follow', '@dk stay', '@skull attack'.")

    local send = self:CreateButton(c, "Send", 86, 22, sendCustom)
    send:SetPoint("LEFT", eb, "RIGHT", 6, 0)
end

---------------------------------------------------------------------------
-- Strategies tab
---------------------------------------------------------------------------

function PBC:BuildStrategiesTab(c)
    self.strategyChecks = {}

    local function column(kind, title, defs, x)
        local h = self:CreateLabel(c, title)
        h:SetPoint("TOPLEFT", x, 0)
        local q = self:CreateButton(c, "Query", 56, 18, function() PBC:QueryStrategies(kind) end,
            "Query " .. kind, "Ask the bot(s) in the scope for their current " .. title:lower() .. " strategies (" .. kind .. " ?).")
        q:SetPoint("TOPLEFT", x + 120, 2)
        for i, def in ipairs(defs) do
            local cb = self:CreateCheck(c, def[1], function(btn)
                PBC:SetStrategy(kind, def[2], btn:GetChecked() and "+" or "-")
            end)
            cb:SetPoint("TOPLEFT", x, -16 - (i - 1) * 19)
            cb.kind, cb.strat = kind, def[2]
            PBC.AddTooltip(cb, def[1], kind .. " +" .. def[2] .. " / " .. kind .. " -" .. def[2] .. "\nApplies to the current scope.")
            self.strategyChecks[#self.strategyChecks + 1] = cb
        end
    end

    column("co", "Combat (co)", self.CombatStrategies, 0)
    column("nc", "Non-combat (nc)", self.NonCombatStrategies, 190)

    local spec = self:CreateButton(c, "Set spec...", 90, 20, function(btn)
        local items = {}
        for _, cl in ipairs(PBC.ClassSpecs) do
            for _, sp in ipairs(cl[3]) do
                items[#items + 1] = { cl[1] .. ": " .. sp[1], function() PBC:SetSpec(cl, sp[2]) end }
            end
        end
        PBC:ShowMenu(btn, "Spec / role strategy", items)
    end, "Set spec", "Switch the spec strategy (and so the role) of the bots of that class in the current scope.\nE.g. make a druid tank: select the druid, then Druid: Bear.")
    spec:SetPoint("TOPLEFT", 190, -16 - #self.NonCombatStrategies * 19 - 6)

    local reset = self:CreateButton(c, "Reset (co !)", 90, 20, function()
        PBC:SendScope("co !")
    end, "Reset combat strategies", "co ! - back to the bot's defaults plus the instance strategy.")
    reset:SetPoint("LEFT", spec, "RIGHT", 4, 0)

    local note = self:CreateLabel(c, "Grey = unknown. Query reads the real state from the bots.", "GameFontDisableSmall")
    note:SetPoint("TOPLEFT", 0, -290)

    local eb = self:CreateEditBox("PBCStrategyBox", c, 120)
    eb:SetPoint("TOPLEFT", 6, -312)
    PBC.AddTooltip(eb, "Custom strategy", "Any strategy name, e.g. 'tremor', 'bthreat', 'healer dps', 'move from group'.")

    local x = 134
    for _, m in ipairs({ { "co", "+" }, { "co", "-" }, { "nc", "+" }, { "nc", "-" } }) do
        local kind, mode = m[1], m[2]
        local b = self:CreateButton(c, kind .. " " .. mode, 56, 22, function()
            PBC:SetStrategy(kind, eb:GetText(), mode)
        end)
        b:SetPoint("TOPLEFT", x, -311)
        x = x + 58
    end
end

-- Switch spec strategy for bots of a class within the current scope.
function PBC:SetSpec(classDef, specName)
    local parts = {}
    for _, sp in ipairs(classDef[3]) do
        if sp[2] ~= specName then parts[#parts + 1] = "-" .. sp[2] end
    end
    parts[#parts + 1] = "+" .. specName
    local cmd = "co " .. table.concat(parts, ",")
    if self:ScopeIsAll() then
        self:SendGroup(classDef[2] .. " " .. cmd)
    else
        local token = classDef[2]:sub(2):upper()
        if token == "DK" then token = "DEATHKNIGHT" end
        local _, info = self:GetGroupMembers()
        local n = 0
        for _, name in ipairs(self:ResolveScope()) do
            if info[name] and info[name].class == token then
                self:Whisper(name, cmd)
                n = n + 1
            end
        end
        if n == 0 then self:Print("No " .. classDef[1] .. " in the current scope.") end
    end
    -- roles change with spec: re-detect shortly after
    self:After("specdetect", 2, function() PBC:DetectAllRoles(false) end)
end

function PBC:RefreshStrategies()
    if not self.strategyChecks then return end
    local targets = self:GetTargets()
    for _, cb in ipairs(self.strategyChecks) do
        local allTrue, allKnown = #targets > 0, #targets > 0
        for _, name in ipairs(targets) do
            local v = self:GetState(name)[cb.kind][cb.strat]
            if v == nil then
                allKnown, allTrue = false, false
            elseif not v then
                allTrue = false
            end
        end
        cb:SetChecked(allTrue and 1 or nil)
        if allKnown then cb.label:SetTextColor(1, 1, 1) else cb.label:SetTextColor(0.55, 0.55, 0.55) end
    end
end

---------------------------------------------------------------------------
-- Tactics tab: every tactic, plus the current instance/boss
---------------------------------------------------------------------------

function PBC:BuildTacticsTab(c)
    local head = self:CreateLabel(c, "")
    head:SetPoint("TOPLEFT", 2, 0)
    head:SetPoint("RIGHT", c, "RIGHT", 0, 0)
    c.head = head

    local tip = self:CreateLabel(c, "", "GameFontHighlightSmall")
    tip:SetPoint("TOPLEFT", 2, -16)
    tip:SetWidth(368)
    c.tip = tip

    local cols, bw, bh = 3, 120, 20
    c.buttons = {}
    for i, key in ipairs(self.TacticOrder) do
        local t = self.Tactics[key]
        local b = CreateFrame("Button", nil, c, "UIPanelButtonTemplate")
        SetSize(b, bw, bh)
        b:SetText(t.label)
        b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        b:SetScript("OnClick", function(_, button) PBC:RunTactic(key, button == "RightButton") end)
        b:SetScript("OnEnter", function(btn) PBC:TacticTooltip(btn, key) end)
        b:SetScript("OnLeave", function() GameTooltip:Hide() end)
        local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
        b:SetPoint("TOPLEFT", col * (bw + 4), -58 - row * (bh + 3))
        b.key = key
        c.buttons[key] = b
    end

    local note = self:CreateLabel(c, "Left-click: do it.  Right-click: undo.  Tactics always target the right role (tanks, healers, melee, ranged) regardless of the selected scope.", "GameFontDisableSmall")
    note:SetPoint("TOPLEFT", 2, -58 - math.ceil(#self.TacticOrder / cols) * (bh + 3) - 6)
    note:SetWidth(368)

    self.tacticsTab = c
end

function PBC:RefreshTacticsTab()
    local c = self.tacticsTab
    if not c then return end
    local inst, boss = self.currentInstance, self:GetCurrentBoss()
    local recommended = {}
    if inst and boss then
        local strat = self:GetInstanceStrategy(inst)
        c.head:SetText(inst.key .. ": |cffffffff" .. boss.name .. "|r" .. (strat and ("  |cff33ff33(bot strategy: " .. strat .. ")|r") or ""))
        c.tip:SetText(boss.tip or "")
        for _, k in ipairs(boss.tactics or {}) do recommended[k] = true end
    elseif self.currentInstanceName then
        c.head:SetText(self.currentInstanceName .. " |cff888888(no encounter data)|r")
        c.tip:SetText("")
    else
        c.head:SetText("Outside instances |cff888888- all tactics available|r")
        c.tip:SetText("")
    end
    for key, b in pairs(c.buttons) do
        if recommended[key] then b:LockHighlight() else b:UnlockHighlight() end
    end
end

---------------------------------------------------------------------------
-- Roster tab
---------------------------------------------------------------------------

function PBC:AddFavorite(name)
    name = self.Trim(name)
    if name == "" then return end
    name = name:sub(1, 1):upper() .. name:sub(2):lower()
    for _, n in ipairs(self.db.favorites) do
        if n == name then return end
    end
    table.insert(self.db.favorites, name)
    table.sort(self.db.favorites)
    self:RefreshFavorites()
end

function PBC:RefreshFavorites()
    if not self.favList then return end
    local items = {}
    for i, name in ipairs(self.db.favorites) do
        items[#items + 1] = {
            text = name,
            tooltip = "Left-click: put name in the box.\nRight-click: remove from list.",
            onClick = function() PBC.rosterBox:SetText(name) end,
            onRightClick = function()
                table.remove(PBC.db.favorites, i)
                PBC:RefreshFavorites()
            end,
        }
    end
    self.favList:SetItems(items)
end

function PBC:BuildRosterTab(c)
    local function getName()
        local n = PBC.Trim(PBC.rosterBox:GetText())
        if n == "" and not PBC:ScopeIsAll() then
            local names = PBC:ResolveScope()
            if #names == 1 then n = names[1] end
        end
        if n == "" then PBC:Print("Enter a character name (or select a single bot on the left).") end
        return n
    end

    local lbl = self:CreateLabel(c, "Bot character name(s), comma separated:")
    lbl:SetPoint("TOPLEFT", 2, 0)

    self.rosterBox = self:CreateEditBox("PBCRosterNameBox", c, 150)
    self.rosterBox:SetPoint("TOPLEFT", 6, -16)

    local add = self:CreateButton(c, "Add bot", 90, 22, function()
        local n = getName()
        if n == "" then return end
        for name in n:gmatch("[^,%s]+") do PBC.db.knownBots[name] = true end
        PBC:ServerCommand(".playerbots bot add " .. n)
    end, "Add bot", "Log in your character(s) as bots and invite them.\n.playerbots bot add <name>[,<name>...]")
    add:SetPoint("TOPLEFT", 166, -15)

    local remove = self:CreateButton(c, "Remove bot", 90, 22, function()
        local n = getName()
        if n == "" then return end
        PBC:ServerCommand(".playerbots bot remove " .. n)
    end, "Remove bot", "Log the bot(s) out.\n.playerbots bot remove <name>")
    remove:SetPoint("TOPLEFT", 259, -15)

    local save = self:CreateButton(c, "Save name", 90, 22, function()
        local n = getName()
        for name in n:gmatch("[^,%s]+") do PBC:AddFavorite(name) end
    end, "Save name", "Add this name to your saved bots list.")
    save:SetPoint("TOPLEFT", 0, -44)

    local init = self:CreateButton(c, "Init gear...", 90, 22, function(btn)
        local n = getName()
        if n == "" then return end
        local items = {}
        for _, q in ipairs(PBC.GearQualities) do
            items[#items + 1] = { q[1], function() PBC:ServerCommand(".playerbots bot init=" .. q[2] .. " " .. n) end }
        end
        items[#items + 1] = { "Auto", function() PBC:ServerCommand(".playerbots bot init=auto " .. n) end }
        PBC:ShowMenu(btn, "Init " .. n, items)
    end, "Init gear", "Re-generate gear for an addclass bot.\n.playerbots bot init=<quality> <name>\nOnly works on addclass bots; not in combat.")
    init:SetPoint("TOPLEFT", 93, -44)

    local addClass = self:CreateButton(c, "Add class...", 90, 22, function(btn)
        local items = {}
        for _, cl in ipairs(PBC.Classes) do
            items[#items + 1] = { cl[1], function() PBC:ServerCommand(".playerbots bot addclass " .. cl[2]) end }
        end
        PBC:ShowMenu(btn, "Add a bot of class", items)
    end, "Add class", "Add a random bot of the chosen class.\n.playerbots bot addclass <class>")
    addClass:SetPoint("TOPLEFT", 186, -44)

    local removeAll = self:CreateButton(c, "Remove group", 90, 22, function()
        PBC:ServerCommand(".playerbots bot remove *")
    end, "Remove group", "Log out all bots in your group.\n.playerbots bot remove *")
    removeAll:SetPoint("TOPLEFT", 279, -44)

    local favLbl = self:CreateLabel(c, "Saved bots:")
    favLbl:SetPoint("TOPLEFT", 2, -78)

    local listBg = CreateFrame("Frame", nil, c)
    listBg:SetPoint("TOPLEFT", 0, -94)
    SetSize(listBg, 372, 196)
    listBg:SetBackdrop(PANEL_BACKDROP)
    listBg:SetBackdropColor(0, 0, 0, 0.5)

    self.favList = self:CreateList("PBCFavoritesList", listBg, 330, 182)
    self.favList.frame:SetPoint("TOPLEFT", 8, -7)

    local addAll = self:CreateButton(c, "Add all saved", 120, 22, function()
        if #PBC.db.favorites == 0 then
            PBC:Print("No saved bots yet.")
            return
        end
        for _, n in ipairs(PBC.db.favorites) do PBC.db.knownBots[n] = true end
        PBC:ServerCommand(".playerbots bot add " .. table.concat(PBC.db.favorites, ","))
    end, "Add all saved", "Log in every saved bot at once.")
    addAll:SetPoint("TOPLEFT", 0, -296)

    local removeSaved = self:CreateButton(c, "Remove all saved", 120, 22, function()
        if #PBC.db.favorites == 0 then return end
        PBC:ServerCommand(".playerbots bot remove " .. table.concat(PBC.db.favorites, ","))
    end, "Remove all saved", "Log out every saved bot.")
    removeSaved:SetPoint("TOPLEFT", 123, -296)

    self:RefreshFavorites()
end

---------------------------------------------------------------------------
-- Options & log tab
---------------------------------------------------------------------------

function PBC:BuildLogTab(c)
    local bg = CreateFrame("Frame", nil, c)
    bg:SetPoint("TOPLEFT", 0, 0)
    SetSize(bg, 372, 150)
    bg:SetBackdrop(PANEL_BACKDROP)
    bg:SetBackdropColor(0, 0, 0, 0.6)

    local log = CreateFrame("ScrollingMessageFrame", nil, bg)
    log:SetPoint("TOPLEFT", 8, -8)
    log:SetPoint("BOTTOMRIGHT", -8, 8)
    log:SetFontObject(GameFontHighlightSmall)
    log:SetJustifyH("LEFT")
    log:SetMaxLines(500)
    log:SetFading(false)
    log:EnableMouseWheel(true)
    log:SetScript("OnMouseWheel", function(self, delta)
        if IsShiftKeyDown() then
            if delta > 0 then self:ScrollToTop() else self:ScrollToBottom() end
        elseif delta > 0 then
            self:ScrollUp()
        else
            self:ScrollDown()
        end
    end)
    if log.SetHyperlinksEnabled then log:SetHyperlinksEnabled(true) end
    log:SetScript("OnHyperlinkClick", function(self, link, text, button)
        SetItemRef(link, text, button)
    end)
    self.logFrame = log
    for _, line in ipairs(self.logBuffer) do log:AddMessage(line) end
    self.logBuffer = {}

    local clear = self:CreateButton(c, "Clear log", 80, 20, function() log:Clear() end)
    clear:SetPoint("TOPRIGHT", 0, -154)

    local y = -156
    local function option(label, get, set, tip)
        local cb = self:CreateCheck(c, label, function(btn) set(btn:GetChecked() and true or false) end)
        cb:SetPoint("TOPLEFT", 0, y)
        cb:SetScript("OnShow", function(btn) btn:SetChecked(get() and 1 or nil) end)
        cb:SetChecked(get() and 1 or nil)
        if tip then PBC.AddTooltip(cb, label, tip) end
        y = y - 20
        return cb
    end

    option("Use server role filters (@tank, @heal...)",
        function() return PBC.db.useFilters end,
        function(v) PBC.db.useFilters = v; PBC:UpdateStatus() end,
        "On: a role command is ONE party/raid message like '@tank follow'; bots decide by their own spec.\nOff: the addon whispers each bot of that role (uses the roles shown here).")
    option("Auto-detect roles when bots join",
        function() return PBC.db.autoDetectRoles end,
        function(v) PBC.db.autoDetectRoles = v end)
    option("Hide whispers to/from bots in chat",
        function() return PBC.db.hideWhispers end,
        function(v) PBC.db.hideWhispers = v end)
    option("Show compact HUD",
        function() return PBC.db.showHUD end,
        function(v) PBC:SetHUDShown(v) end)
    option("HUD: show bot tiles",
        function() return PBC.db.showRoster end,
        function(v) PBC.db.showRoster = v; PBC:RefreshHUD() end)
    option("HUD: show boss tactics in instances",
        function() return PBC.db.showEncounter end,
        function(v) PBC.db.showEncounter = v; PBC:RefreshHUD() end)
    option("Lock HUD position",
        function() return PBC.db.hudLocked end,
        function(v) PBC.db.hudLocked = v end)
    option("Show minimap button",
        function() return PBC.db.minimap.show end,
        function(v) PBC:SetMinimapShown(v) end)

    local scaleLbl = self:CreateLabel(c, "", "GameFontHighlightSmall")
    scaleLbl:SetPoint("TOPLEFT", 4, y - 6)
    local function updScale() scaleLbl:SetText(("HUD scale: %.0f%%"):format((PBC.db.hudScale or 1) * 100)) end
    updScale()
    local minus = self:CreateButton(c, "-", 24, 20, function()
        PBC:SetHUDScale(math.max(0.6, (PBC.db.hudScale or 1) - 0.1)); updScale()
    end)
    minus:SetPoint("TOPLEFT", 110, y - 2)
    local plus = self:CreateButton(c, "+", 24, 20, function()
        PBC:SetHUDScale(math.min(1.6, (PBC.db.hudScale or 1) + 0.1)); updScale()
    end)
    plus:SetPoint("LEFT", minus, "RIGHT", 2, 0)
end
