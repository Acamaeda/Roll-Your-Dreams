@tool
extends RYDTimer
var display_name = "Time"
var display = true
func _validate_property(property: Dictionary):
	if property.name == "rate" || property.name == "value":
		property.usage = PROPERTY_USAGE_NO_EDITOR
	super(property)

func format():
	return Utils.format.formatTime(value)
