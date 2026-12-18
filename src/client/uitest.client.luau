local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Fuyu = require(ReplicatedStorage.Shared.Fuyu)
local Signal = require(ReplicatedStorage.Packages.Signal)

local plr = Players.LocalPlayer
local plrGUI = plr.PlayerGui

local Element = Fuyu.Import()

--==============================================================
-- // SIGNALS & HELPERS
--==============================================================

local OnButtonActivated = Signal.new()

local function CreateBracket(anchor: Vector2, pos: UDim2, rot: number)
	return Element.new("Frame")
		:SetProperties({
			Size = UDim2.fromOffset(10, 10),
			AnchorPoint = anchor,
			Position = pos,
			BackgroundTransparency = 1,
			Rotation = rot,
		})
		:AddChildren({
			-- Horizontal tick
			Element.new("Frame"):SetProperties({
				Size = UDim2.new(1, 0, 0, 2),
				BackgroundColor3 = Color3.fromRGB(255, 65, 95),
				BorderSizePixel = 0,
			}),
			-- Vertical tick
			Element.new("Frame"):SetProperties({
				Size = UDim2.new(0, 2, 1, 0),
				BackgroundColor3 = Color3.fromRGB(255, 65, 95),
				BorderSizePixel = 0,
			}),
		})
end

--==============================================================
-- // STYLES
--==============================================================

local function SciFiCrimsonButton(element: Fuyu.Element)
	local baseColor = Color3.fromRGB(28, 10, 16)
	local hoverColor = Color3.fromRGB(52, 16, 26)
	local pressColor = Color3.fromRGB(18, 6, 10)

	local label = Element.new("TextLabel")
		:SetProperties({
			Name = "Label",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "ENGAGE // PROTOCOL",
			TextColor3 = Color3.fromRGB(255, 225, 230),
			TextSize = 15,
			Font = Enum.Font.Code,
			ZIndex = 3,
		})

	local glowStroke = Element.new("UIStroke")
		:SetProperties({
			Color = Color3.fromRGB(220, 40, 75),
			Thickness = 1.5,
			Transparency = 0.25,
		})

	element:SetProperties({
		Name = "SciFiButton",
		Size = UDim2.fromOffset(230, 52),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = baseColor,
		AutoButtonColor = false,
		BorderSizePixel = 0,
		Text = "",
	})
	:AddChildren({
		Element.new("UICorner"):SetProperties({
			CornerRadius = UDim.new(0, 4),
		}),

		glowStroke,

		-- Subtle crimson energy gradient
		Element.new("UIGradient"):SetProperties({
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 110, 120)),
			}),
			Rotation = 90,
		}),

		-- Inner recessed core plate
		Element.new("Frame")
			:SetProperties({
				Name = "InnerCore",
				Size = UDim2.new(1, -8, 1, -8),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundColor3 = Color3.fromRGB(45, 14, 22),
				BackgroundTransparency = 0.35,
				BorderSizePixel = 0,
				ZIndex = 2,
			})
			:AddChildren({
				Element.new("UICorner"):SetProperties({
					CornerRadius = UDim.new(0, 2),
				}),
				Element.new("UIStroke"):SetProperties({
					Color = Color3.fromRGB(255, 80, 110),
					Thickness = 1,
					Transparency = 0.7,
				}),
			}),

		-- Tactical HUD corner brackets
		CreateBracket(Vector2.new(0, 0), UDim2.fromOffset(3, 3), 0),
		CreateBracket(Vector2.new(1, 0), UDim2.new(1, -3, 0, 3), 90),
		CreateBracket(Vector2.new(1, 1), UDim2.new(1, -3, 1, -3), 180),
		CreateBracket(Vector2.new(0, 1), UDim2.new(0, 3, 1, -3), 270),

		-- Bottom laser accent bar
		Element.new("Frame"):SetProperties({
			Name = "LaserBar",
			Size = UDim2.new(0.45, 0, 0, 2),
			Position = UDim2.new(0.5, 0, 1, -2),
			AnchorPoint = Vector2.new(0.5, 1),
			BackgroundColor3 = Color3.fromRGB(255, 50, 85),
			BorderSizePixel = 0,
			ZIndex = 4,
		}),

		label,
	})
end

--==============================================================
-- // DECLARATION & RENDER
--==============================================================

local interface = Element.new("ScreenGui")
	:SetProperties({
		Name = "SciFiHUD",
		ResetOnSpawn = false,
	})
	:AddChildren({
		Element.new("TextButton"):RunMethod(SciFiCrimsonButton),
	})

Fuyu.Render(plrGUI, interface)
