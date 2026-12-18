local ReplicatedStorage = game:GetService("ReplicatedStorage")
--[[
	Element
	========

	Represents a GUI element definition used to construct and manage
	a hierarchy of Roblox GUI instances.

	Elements contain properties, child elements, and methods that
	can be executed during the construction process.

	API
	---

	Element.new(identity: GuiClassName): Element
		Creates a new Element with the specified GUI class identity.
		chainable.

	Element.SetProperties(self: Element, properties: Properties): Element
		Assigns properties to the Element. Existing properties are overwritten.
		chainable.

	Element.AddChildren(self: Element, children: {Element}): Element
		Appends child Elements to the Element's hierarchy.
		chainable.

	Element.RunMethod(self: Element, method: (Element) -> ()): Element
		Executes a custom method with the current Element as its argument, convenient for creating presets.
		chainable.

	Example
	-------

	local element = Element.new("Frame")
		:SetProperties({
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(1, 0, 0)
		})
		:AddChildren({
			Element.new("TextLabel")
		})
]]

local TableUtils = require(ReplicatedStorage.Shared.Utils.TableUtils)
local Types = require(script.Parent.Types)
local Element = {}
Element.__index = Element

export type Element = typeof(setmetatable({}::{
	ClassName: Types.GuiClassName,
	Children: {Element},
	Properties: Types.Properties,
	Instance: GuiObject?
}, Element))

function Element.new(className: Types.GuiClassName) : Element
	local self = setmetatable({}, Element) :: Element

	self.ClassName = className
	self.Children = {}
	self.Properties = {}

	return self
end

function Element.SetProperties(self: Element, properties: Types.Properties) : Element
	TableUtils.Merge(self.Properties, properties)
	return self
end

function Element.AddChildren(self: Element, children: {Element}) : Element
	TableUtils.Merge(self.Children, children)
	return self
end

function Element.RunMethod(self: Element, method: (self: Element)->(), ...:any) : Element
	method(self, ...)
	return self
end

function Element.Mount(self: Element, parent: Instance)
	local instance = Instance.new(self.ClassName)
	self.Instance = instance
	instance.Parent = parent
	
	for name, value in self.Properties do
		instance[name] = value
	end

	for _, child in self.Children do
		child:Mount(instance)
	end
end

return Element