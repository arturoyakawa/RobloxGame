local Element = require(script.Element)

local Fuyu = {}
Fuyu.__index = Fuyu

setmetatable(Fuyu, Element)

export type Fuyu = Element.Element & typeof(setmetatable({} :: {
    Parent: PlayerGui,
}, Fuyu))

function Fuyu.new(parent: PlayerGui, properties: Element.Style, children: { Element.Element }): Fuyu
    local self = Element.new(properties, children) :: Fuyu
    setmetatable(self, Fuyu)

    self:SetParent(parent)
	local ui = self:SetInstance(Instance.new("ScreenGui"))
	ui.Name = "FuyuUI"

    return self
end

return Fuyu
