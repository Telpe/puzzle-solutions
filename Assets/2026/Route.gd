extends Node
enum RouteState{Paused, Working, Deadend, Ended}
const RouteStep = preload("res://Assets/2026/RouteStep.gd")
var statusV = RouteState.Paused
@export var Status : RouteState:
	get:
		return statusV
var stepsV : Array[RouteStep] = []
@export var Steps:Array[RouteStep]:
	get:
		return stepsV
	set(value):
		if RouteState.Paused == statusV && stepsV.is_empty():
			stepsV = value
		else:
			print("!Warning, could not write to Steps in Route.\nTo write, the route must be paused and have no steps yet.")



func next_step_options() -> Array[Vector2]:
	var options : Array[Vector2] = []
	
	
	
	return options

func build_route() -> void:
	statusV = RouteState.Working
	while RouteState.Working == statusV:
		build_next_step()

func build_next_step() -> void:
	var options = next_step_options()
	
	match options.size():
		0:
			statusV = RouteState.Paused
			# TODO choose an ended state instead
		1:
			var t = RouteStep.new()
			t.Position = options[0]
			stepsV.append(t)
		_:
			pass # Ask to be cloned n times.
	
