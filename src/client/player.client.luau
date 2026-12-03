local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Fuyu = require(ReplicatedStorage.Shared.Fuyu)

local Button = Fuyu.Import()

local plr = Players.LocalPlayer
local plrGui = plr.PlayerGui

local fuyu = Fuyu.new(plrGui, {
	Button.new()
})

fuyu:Mount()