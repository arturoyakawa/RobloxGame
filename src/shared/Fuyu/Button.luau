local Element = require(script.Parent.Element)
local Button = {}
Button.__index = Button
setmetatable(Button, Element)

export type Button = typeof(setmetatable({}::{

}, Button)) & Element.Element

function Button.new() : Button
	local self = Element.new() :: Button
	setmetatable(self, Button)

	self:SetProperties({
		Size = UDim2.fromOffset(40,40),
		Position = UDim2.fromScale(.5,.5)
	})

	return self
end

function Button.Init(self: Button)
	self:SetInstance(Instance.new("TextButton"))
end

return Button