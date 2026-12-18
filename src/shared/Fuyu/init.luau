local ElementClass = require(script.Element)
local Types = require(script.Types)
local Fuyu = {}

export type Properties = Types.Properties
export type GuiInstances = Types.GuiClassName
export type Element = ElementClass.Element

function Fuyu.Import()
	return ElementClass
end

function Fuyu.Render(location: Instance, hierarchy: ElementClass.Element)
	hierarchy:Mount(location)
end

return Fuyu