extends Node
enum RouteState{Paused, Searching, Deadend, Ended}
const RouteStep = preload("res://Assets/2026/RouteStep.gd")
var stateV = RouteState.Paused
@export var State : RouteState:
	get:
		return stateV
var stepsV : Array[RouteStep] = []
@export var Steps:Array[RouteStep]:
	get:
		return stepsV
	set(value):
		if RouteState.Paused == stateV && stepsV.is_empty():
			stepsV = value
		else:
			print("!Warning, could not write to Steps in Route.\nTo write, the route must be paused and have no steps yet.")
signal paused()
signal searching()
signal deadended()
signal ended()
signal state_changed_from(state:RouteState)


func change_state(new_state:RouteState) -> void:
	var StateWas = stateV
	stateV = new_state
	match new_state:
		RouteState.Paused:
			paused.emit()
		RouteState.Searching:
			searching.emit()
		RouteState.Deadend:
			deadended.emit()
		RouteState.Ended:
			ended.emit()
	state_changed_from.emit(StateWas)
