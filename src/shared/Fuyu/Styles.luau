local Styles = {}

export type Properties = {
	Name: string?,

	Visible: boolean?,
	Active: boolean?,
	Selectable: boolean?,
	Interactable: boolean?,

	Position: UDim2?,
	Size: UDim2?,
	AnchorPoint: Vector2?,
	Rotation: number?,

	BackgroundColor3: Color3?,
	BackgroundTransparency: number?,
	BorderColor3: Color3?,
	BorderSizePixel: number?,

	ZIndex: number?,
	LayoutOrder: number?,

	AutomaticSize: Enum.AutomaticSize?,
	SizeConstraint: Enum.SizeConstraint?,
	ClipsDescendants: boolean?,
}

export type Theme = {
	Properties: Properties
}

export type Style = {
	General: Theme?,
	Button: Theme?
}

return Styles