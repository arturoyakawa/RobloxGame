local Button = require(script.Button)
local Element = require(script.Element)

local Fuyu = {}
Fuyu.__index = Fuyu

setmetatable(Fuyu, Element)

export type Fuyu = Element.Element & typeof(setmetatable({} :: {
    Parent: PlayerGui,
}, Fuyu))

function Fuyu.Import() : (typeof(Button))
	return Button
end

function Fuyu.new(plrGu: PlayerGui, children: {Element.Element}?): Fuyu
    local self = Element.new() :: Fuyu
    setmetatable(self, Fuyu)

	self:SetParent(plrGu)

	if children then
		self:AddChildren(children)
	end

    return self
end

function Fuyu.Init(self: Fuyu)
	self:SetParent(self.Parent)
	local ui = self:SetInstance(Instance.new("ScreenGui"))
end

return Fuyu