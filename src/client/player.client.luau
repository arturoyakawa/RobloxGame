local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fuyu = require(ReplicatedStorage.Shared.Fuyu)
local Element = require(ReplicatedStorage.Shared.Fuyu.Element)

local plr = Players.LocalPlayer
local plrGui = plr.PlayerGui

--[[local Zone, Button = Fuyu.Import()

local ui = Fuyu.new(plrGui, {
	Zone.new({
		Position = Vector2.new(100, 100),
		Size = Vector2.new(300, 200),

		Layout = "Vertical",
		Gap = 8,
		Padding = 8,

		Children = {
			Button.new({
				Text = "Play",
				Size = Vector2.new(200, 40),
				Style = "Primary",

				OnActivated = function()
					print("Play pressed")
				end,
			}),

			Button.new({
				Text = "Settings",
				Size = Vector2.new(200, 40),
				Style = "Secondary",
				Icon = "rbxassetid://123456",
				IconPosition = "Left",
			}),
		},
	}),
})]]


local ui = Fuyu.new(plrGui, 
{
	
}, 
{
	Element.new(
		{},
		{},
		function(self, parent: Instance)
			local f = self:SetInstance(Instance.new("Frame"))
			f.Size = UDim2.fromOffset(200, 100)
			f.Position = UDim2.fromOffset(100, 100)

			return f
		end
	)
})

ui:Mount()