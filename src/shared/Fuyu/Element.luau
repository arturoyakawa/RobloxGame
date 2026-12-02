local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Janitor = require(ReplicatedStorage.Packages.Janitor)
local Signal = require(ReplicatedStorage.Packages.Signal)
local Element = {}
Element.__index = Element

export type Style = {
    -- Identity
    Name: string?,

    -- Visibility
    Visible: boolean?,
    Active: boolean?,
    Selectable: boolean?,
    Interactable: boolean?,

    -- Transform
    Position: UDim2?,
    Size: UDim2?,
    AnchorPoint: Vector2?,
    Rotation: number?,

    -- Appearance
    BackgroundColor3: Color3?,
    BackgroundTransparency: number?,
    BorderColor3: Color3?,
    BorderSizePixel: number?,

    -- Hierarchy
    ZIndex: number?,
    LayoutOrder: number?,

    -- Layout behavior
    AutomaticSize: Enum.AutomaticSize?,
    SizeConstraint: Enum.SizeConstraint?,
    ClipsDescendants: boolean?,
}

export type Element = typeof(setmetatable({} :: {
    Properties: Style,
    Children: { Element },
	Parent: Instance,
	Instance: Instance,
	OnMount: Signal.Signal<Element, Instance>,
	_janitor: Janitor.Janitor
}, Element))

function Element.new(properties: Style, children: { Element }): Element
    local self = setmetatable({}, Element) :: Element

    self.Properties = properties
    self.Children = children
	self.OnMount = Signal.new()

    return self
end

function Element.SetParent(self: Element, parent: Instance)
	self.Parent = parent
end

function Element.SetInstance<T>(self: Element, instance: T) : T
	assert(typeof(instance) == "Instance", "SetInstance expects an Instance")

	self.Instance = instance
    self.Instance.Parent = self.Parent
	return instance
end

function Element.SetOnMount(self: Element, callback: (self: Element, parent: Instance) -> ())
	self.OnMount:Connect(callback)
end

function Element.Destroy(self :Element)
	for _, child in self.Children do
		child:Destroy()
	end
	self._janitor:Destroy()
end

function Element.Mount(self: Element)
	if self.OnMount then
		self.OnMount:Fire(self, self.Parent)
	end

	for _, child in self.Children do 
		child:SetParent(self.Instance)
		child:Mount()
	end
end

return Element
