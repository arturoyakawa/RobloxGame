
--!strict

--[[
	Riven
	Types.luau

	Central definitions for GUI instances and properties.
]]

--==============================================================
-- Instance
--==============================================================

type InstanceProperties = {
	Name: string?,
	Archivable: boolean?,
}

--==============================================================
-- GuiObject
--==============================================================

type GuiObjectProperties = {
	Active: boolean?,
	AnchorPoint: Vector2?,
	AutomaticSize: Enum.AutomaticSize?,

	BackgroundColor3: Color3?,
	BackgroundTransparency: number?,

	BorderColor3: Color3?,
	BorderMode: Enum.BorderMode?,
	BorderSizePixel: number?,

	ClipsDescendants: boolean?,
	Interactable: boolean?,

	LayoutOrder: number?,

	NextSelectionDown: GuiObject?,
	NextSelectionLeft: GuiObject?,
	NextSelectionRight: GuiObject?,
	NextSelectionUp: GuiObject?,

	Position: UDim2?,
	Rotation: number?,

	Selectable: boolean?,
	SelectionImageObject: GuiObject?,
	SelectionOrder: number?,

	Size: UDim2?,
	SizeConstraint: Enum.SizeConstraint?,

	Visible: boolean?,
	ZIndex: number?,
}

--==============================================================
-- LayerCollector
--==============================================================

type LayerCollectorProperties = {
	Enabled: boolean?,
	ZIndexBehavior: Enum.ZIndexBehavior?,
}

--==============================================================
-- GuiBase3d
--==============================================================

type GuiBase3dProperties = {
	Adornee: Instance?,
	AlwaysOnTop: boolean?,
	Brightness: number?,
	LightInfluence: number?,
}

--==============================================================
-- Text
--==============================================================

type TextProperties = {
	Font: Enum.Font?,
	FontFace: Font?,

	LineHeight: number?,
	MaxVisibleGraphemes: number?,

	RichText: boolean?,

	Text: string?,
	TextColor3: Color3?,
	TextDirection: Enum.TextDirection?,

	TextScaled: boolean?,
	TextSize: number?,
	TextStrokeColor3: Color3?,
	TextStrokeTransparency: number?,
	TextTransparency: number?,

	TextTruncate: Enum.TextTruncate?,
	TextWrapped: boolean?,

	TextXAlignment: Enum.TextXAlignment?,
	TextYAlignment: Enum.TextYAlignment?,
}

--==============================================================
-- Image
--==============================================================

type ImageProperties = {
	Image: string?,
	ImageColor3: Color3?,
	ImageRectOffset: Vector2?,
	ImageRectSize: Vector2?,
	ImageTransparency: number?,

	ResampleMode: Enum.ResamplerMode?,
	ScaleType: Enum.ScaleType?,

	SliceCenter: Rect?,
	SliceScale: number?,

	TileSize: UDim2?,
}

--==============================================================
-- Button
--==============================================================

type ButtonProperties = {
	AutoButtonColor: boolean?,
	Modal: boolean?,
	Selected: boolean?,
	Style: Enum.ButtonStyle?,
}

--==============================================================
-- ScrollingFrame
--==============================================================

type ScrollingFrameProperties = {
	AutomaticCanvasSize: Enum.AutomaticSize?,

	BottomImage: string?,
	CanvasPosition: Vector2?,
	CanvasSize: UDim2?,

	ElasticBehavior: Enum.ElasticBehavior?,

	HorizontalScrollBarInset: Enum.ScrollBarInset?,

	MidImage: string?,

	ScrollBarImageColor3: Color3?,
	ScrollBarImageTransparency: number?,
	ScrollBarThickness: number?,

	ScrollingDirection: Enum.ScrollingDirection?,
	ScrollingEnabled: boolean?,

	TopImage: string?,

	VerticalScrollBarInset: Enum.ScrollBarInset?,
	VerticalScrollBarPosition: Enum.VerticalScrollBarPosition?,
}

--==============================================================
-- CanvasGroup
--==============================================================

type CanvasGroupProperties = {
	GroupColor3: Color3?,
	GroupTransparency: number?,
}

--==============================================================
-- ViewportFrame
--==============================================================

type ViewportFrameProperties = {
	Ambient: Color3?,
	CurrentCamera: Camera?,
	ImageColor3: Color3?,
	LightColor: Color3?,
	LightDirection: Vector3?,
}

--==============================================================
-- TextBox
--==============================================================

type TextBoxProperties = {
	ClearTextOnFocus: boolean?,
	MultiLine: boolean?,
	PlaceholderColor3: Color3?,
	PlaceholderText: string?,
	ShowNativeInput: boolean?,
	TextEditable: boolean?,
	TextInputType: Enum.TextInputType?,
}

--==============================================================
-- ScreenGui
--==============================================================

type ScreenGuiProperties = {
	DisplayOrder: number?,
	IgnoreGuiInset: boolean?,
	ResetOnSpawn: boolean?,
	ScreenInsets: Enum.ScreenInsets?,
	ClipToDeviceSafeArea: boolean?,
}

--==============================================================
-- BillboardGui
--==============================================================

type BillboardGuiProperties = {
	MaxDistance: number?,
	PlayerToHideFrom: Player?,

	Size: UDim2?,
	StudsOffset: Vector3?,
	StudsOffsetWorldSpace: Vector3?,

	ExtentsOffset: Vector3?,
	ExtentsOffsetWorldSpace: Vector3?,
}

--==============================================================
-- SurfaceGui
--==============================================================

type SurfaceGuiProperties = {
	CanvasSize: Vector2?,
	Face: Enum.NormalId?,
	PixelsPerStud: number?,
	SizingMode: Enum.SurfaceGuiSizingMode?,
	ToolPunchThroughDistance: number?,
	ZOffset: number?,
}

--==============================================================
-- UI Components
--==============================================================

type UICornerProperties = {
	CornerRadius: UDim?,
}

type UIGradientProperties = {
	Color: ColorSequence?,
	Enabled: boolean?,
	Offset: Vector2?,
	Rotation: number?,
	Transparency: NumberSequence?,
}

type UIStrokeProperties = {
	Color: Color3?,
	Enabled: boolean?,
	LineJoinMode: Enum.LineJoinMode?,
	Thickness: number?,
	Transparency: number?,
	ApplyStrokeMode: Enum.ApplyStrokeMode?,
}

type UIPaddingProperties = {
	PaddingBottom: UDim?,
	PaddingLeft: UDim?,
	PaddingRight: UDim?,
	PaddingTop: UDim?,
}

type UIScaleProperties = {
	Scale: number?,
}

type UIAspectRatioConstraintProperties = {
	AspectRatio: number?,
	AspectType: Enum.AspectType?,
	DominantAxis: Enum.DominantAxis?,
}

type UISizeConstraintProperties = {
	MaxSize: Vector2?,
	MinSize: Vector2?,
}

type UITextSizeConstraintProperties = {
	MaxTextSize: number?,
	MinTextSize: number?,
}

type UIListLayoutProperties = {
	FillDirection: Enum.FillDirection?,
	HorizontalAlignment: Enum.HorizontalAlignment?,
	VerticalAlignment: Enum.VerticalAlignment?,
	Padding: UDim?,
	SortOrder: Enum.SortOrder?,
}

type UIGridLayoutProperties = {
	CellPadding: UDim2?,
	CellSize: UDim2?,

	FillDirection: Enum.FillDirection?,
	FillDirectionMaxCells: number?,

	HorizontalAlignment: Enum.HorizontalAlignment?,
	VerticalAlignment: Enum.VerticalAlignment?,

	SortOrder: Enum.SortOrder?,
	StartCorner: Enum.StartCorner?,
}

type UITableLayoutProperties = {
	FillDirection: Enum.FillDirection?,
	MajorAxis: Enum.TableMajorAxis?,
	Padding: UDim2?,
	SortOrder: Enum.SortOrder?,
}

type UIPageLayoutProperties = {
	Animated: boolean?,
	Circular: boolean?,

	EasingDirection: Enum.EasingDirection?,
	EasingStyle: Enum.EasingStyle?,

	GamepadInputEnabled: boolean?,
	ScrollWheelInputEnabled: boolean?,
	TouchInputEnabled: boolean?,

	Padding: UDim?,
	TweenTime: number?,
}

--==============================================================
-- VideoFrame
--==============================================================

type VideoFrameProperties = {
	Looped: boolean?,
	Playing: boolean?,
	TimePosition: number?,
	Video: string?,
	Volume: number?,
}

--==============================================================
-- Combined Properties
--==============================================================

export type Properties =
	InstanceProperties
	& GuiObjectProperties
	& LayerCollectorProperties
	& GuiBase3dProperties

	& TextProperties
	& ImageProperties
	& ButtonProperties

	& ScrollingFrameProperties
	& CanvasGroupProperties
	& ViewportFrameProperties
	& TextBoxProperties
	& VideoFrameProperties

	& ScreenGuiProperties
	& BillboardGuiProperties
	& SurfaceGuiProperties

	& UICornerProperties
	& UIGradientProperties
	& UIStrokeProperties
	& UIPaddingProperties
	& UIScaleProperties
	& UIAspectRatioConstraintProperties
	& UISizeConstraintProperties
	& UITextSizeConstraintProperties
	& UIListLayoutProperties
	& UIGridLayoutProperties
	& UITableLayoutProperties
	& UIPageLayoutProperties

--==============================================================
-- GUI Class Names
--==============================================================

export type GuiClassName =
	"ScreenGui"
	| "BillboardGui"
	| "SurfaceGui"

	| "Frame"
	| "ScrollingFrame"
	| "CanvasGroup"
	| "ViewportFrame"
	| "VideoFrame"

	| "TextLabel"
	| "TextButton"
	| "TextBox"

	| "ImageLabel"
	| "ImageButton"

	| "UICorner"
	| "UIGradient"
	| "UIStroke"
	| "UIPadding"
	| "UIScale"
	| "UIAspectRatioConstraint"
	| "UISizeConstraint"
	| "UITextSizeConstraint"
	| "UIListLayout"
	| "UIGridLayout"
	| "UITableLayout"
	| "UIPageLayout"

return {}
