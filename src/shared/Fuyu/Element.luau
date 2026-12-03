local Styles = require(script.Parent.Styles)

local Element = {}
Element.__index = Element

export type Element = typeof(setmetatable({} :: {
	Properties: Styles.Properties & {Parent: Instance},
	Children: { Element },

	Parent: Instance?,
	Instance: Instance?,

	Init: (self: Element) -> (),
}, Element))

function Element.new(): Element
	local self = setmetatable({}, Element) :: Element

	self.Children = {}
	self.Properties = {}

	return self
end

function Element.AddChildren(self: Element, children: {Element}): Element
	for _, child in children do
		table.insert(self.Children, child)
	end

	return self
end

function Element.SetProperties(self: Element, properties: { [string]: any }): Element
	for property, value in properties do
		self.Properties[property] = value
	end

	return self
end

function Element.SetParent(self: Element, parent: Instance): Element
	self:SetProperties({
		Parent = parent
	})
	return self
end

function Element.SetInstance<T>(self: Element, instance: T): T
	self.Instance = instance :: any
	return instance
end

function Element.Init(self: Element)
	error("override this method in a subclass")
end

function Element.Mount(self: Element)
	self:Init()

	assert(self.Instance, "Element has no Instance")
	assert(self.Properties.Parent, "Element has no Parent")

	for property, value in pairs(self.Properties) do
		self.Instance[property] = value
	end

	for _, child in self.Children do
		child:SetParent(self.Instance)
		child:Mount()
	end
end

function Element.Destroy(self: Element)
	for _, child in self.Children do
		child:Destroy()
	end

	if self.Instance then
		self.Instance:Destroy()
	end
end

return Element