-- Playerbots Commander - minimap button

local PBC = PBC

local function UpdatePosition(b)
    local angle = math.rad(PBC.db.minimap.angle or 200)
    b:ClearAllPoints()
    b:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * 80, math.sin(angle) * 80)
end

local function OnDragUpdate(b)
    local mx, my = Minimap:GetCenter()
    local px, py = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    px, py = px / scale, py / scale
    PBC.db.minimap.angle = math.deg(math.atan2(py - my, px - mx))
    UpdatePosition(b)
end

function PBC:InitMinimap()
    local b = CreateFrame("Button", "PBCMinimapButton", Minimap)
    self.SetSize(b, 31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local bg = b:CreateTexture(nil, "BACKGROUND")
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    self.SetSize(bg, 20, 20)
    bg:SetPoint("TOPLEFT", 7, -5)

    local icon = b:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\Icons\\Ability_Warrior_BattleShout")
    self.SetSize(icon, 20, 20)
    icon:SetTexCoord(0.05, 0.95, 0.05, 0.95)
    icon:SetPoint("TOPLEFT", 7, -6)

    local border = b:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    self.SetSize(border, 53, 53)
    border:SetPoint("TOPLEFT")

    b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    b:RegisterForDrag("LeftButton")
    b:SetScript("OnDragStart", function(btn) btn:SetScript("OnUpdate", OnDragUpdate) end)
    b:SetScript("OnDragStop", function(btn) btn:SetScript("OnUpdate", nil) end)
    b:SetScript("OnClick", function(_, button)
        if button == "RightButton" then
            PBC:SetHUDShown(not PBC.db.showHUD)
        else
            PBC:Toggle()
        end
    end)
    b:SetScript("OnEnter", function(btn)
        GameTooltip:SetOwner(btn, "ANCHOR_LEFT")
        GameTooltip:SetText("Playerbots Commander", 1, 1, 1)
        GameTooltip:AddLine("Left-click: toggle panel", 0.9, 0.82, 0.3)
        GameTooltip:AddLine("Right-click: toggle compact HUD", 0.9, 0.82, 0.3)
        GameTooltip:AddLine("Drag: move button", 0.9, 0.82, 0.3)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)

    self.minimapButton = b
    UpdatePosition(b)
    if self.db.minimap.show then b:Show() else b:Hide() end
end

function PBC:SetMinimapShown(show)
    self.db.minimap.show = show and true or false
    if not self.minimapButton then return end
    if show then self.minimapButton:Show() else self.minimapButton:Hide() end
end
