extends Sprite2D
class_name GenericIngredient

const CURSOR_NOT_HELD = preload("res://imports/pawwithclaw_cursor.png")
const CURSOR_HELD = preload("res://imports/pawnoclaw_cursor.png")

const BASE_SCALE = 0.8

@export var area: Area2D
@export var cook_particles: CPUParticles2D
@export var cook_time: float = 8
@export var cook_color: Gradient

var hovered: bool = false
var held: bool = false
var cooking: bool = false
var queue_cooking: bool = false

var cooked_for: float = 0

func _ready() -> void:
	assert(area != null, "area is null for ingredient of name %s" % name)
	
	area.connect("mouse_entered", on_mouse_enter)
	area.connect("mouse_exited", on_mouse_exit)
	area.connect("area_entered", on_area_entered)
	area.connect("area_exited", on_area_exited)
	

func _physics_process(delta: float) -> void:
	
	cooking = queue_cooking and not held
	
	if cooking:
		cooked_for += delta
		modulate = cook_color.sample(cooked_for / cook_time / 2)
	
	if (Input.is_action_just_pressed("click") and cooking):
		print("sending to next step")
	
	if (Input.is_action_pressed("click") and hovered) != held:
		held = !held if not cooking else false
		scale = Vector2i.ONE * (float(held) * 0.2 + 1) * BASE_SCALE
		Input.set_custom_mouse_cursor(CURSOR_HELD if held else CURSOR_NOT_HELD)
	
	cook_particles.emitting = (not held) and cooking
	
	if held:
		global_position = get_global_mouse_position()

func on_mouse_enter():
	if held: return
	hovered = true
	
func on_mouse_exit():
	if held: return
	hovered = false
	
func on_area_entered(a: Area2D):
	queue_cooking = a.is_in_group("cook_plate")
	
func on_area_exited(a: Area2D):
	queue_cooking = false if a.is_in_group("cook_plate") else queue_cooking
		
