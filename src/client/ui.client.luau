local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fuyu = require(ReplicatedStorage.Shared.Fuyu)

local plr = Players.LocalPlayer
local plrGUI = plr.PlayerGui

local Element = Fuyu.Import()

--==============================================================
-- // STYLES
--==============================================================

-- // BUTTON

local function Button1(element: Fuyu.Element)
	element:SetProperties({
		Size = UDim2.fromOffset(180, 48),
		BackgroundColor3 = Color3.fromRGB(35, 18, 25),
		BorderSizePixel = 0,
		Text = ""
	})
	:AddChildren({
		Element.new("UICorner")
			:SetProperties({
				CornerRadius = UDim.new(0, 8),
			}),

		Element.new("UIStroke")
			:SetProperties({
				Color = Color3.fromRGB(155, 45, 65),
				Thickness = 1.5,
			}),

		Element.new("TextLabel")
			:SetProperties({
				Name = "Label",
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = "CRIMSON",
				TextColor3 = Color3.fromRGB(245, 220, 225),
				TextSize = 16,
				Font = Enum.Font.Nunito,
			}),
	})
end

-- //

--==============================================================
-- // DECLARATION
--==============================================================

local interface = Element.new("ScreenGui")
:AddChildren({
	Element.new("TextButton")
	:RunMethod(Button1)
})

--==============================================================
-- // RENDER
--==============================================================

Fuyu.Render(plrGUI, interface)