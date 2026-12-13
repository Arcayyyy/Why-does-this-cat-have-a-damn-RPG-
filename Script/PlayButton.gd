extends TextureButton

var IsHovered := false
var IsPressed := false
var IsInSettingMenu := false

@onready var AnimPlayer = %AnimPl

var PressedNoCursor := preload("res://Import/Art/Button/PressedNoCursor.png")
var PressedCursorOn := preload("res://Import/Art/Button/PressedCursorOn.png")


func _ready() -> void:
	connect("pressed", Callable(self, "OnButtonPressed"))
	connect("mouse_entered", Callable(self, "OnMouseEntered"))
	connect("mouse_exited", Callable(self, "OnMouseExited"))


func OnButtonPressed() -> void:
	if !disabled:
		SP.PlaySound("Click", -5, 1.0, 1.0)
		if !IsPressed:
			IsPressed = true
		else:
			IsPressed = false
		if !IsInSettingMenu:
			IsInSettingMenu = true
			GoToSettingMenu()


func OnMouseEntered():
	if !disabled:
		IsHovered = true
		UpdateTexture()
		SP.PlaySound("Hover", -20, 1.0, 1.0)


func OnMouseExited():
	if !disabled:
		IsHovered = false
		UpdateTexture()


func UpdateTexture():
	if IsHovered:
		texture_pressed = PressedCursorOn
	else:
		texture_pressed = PressedNoCursor


func GoToSettingMenu():
	AnimPlayer.play("GoToSettingMenu")
