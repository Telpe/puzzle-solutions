extends Node2D
const Route = preload("res://Assets/2026/Route.gd")
const RouteStep = preload("res://Assets/2026/RouteStep.gd")
@export var Routes : Array[Route] = []

var focused_route : Route = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	focused_route = Route.new()
	Routes.append(focused_route)
	
	var tStep = RouteStep.new()
	tStep.Position = self.position
	focused_route.Steps.append(tStep)
	
	focused_route.change_state(Route.RouteState.Searching)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Route.RouteState.Searching == focused_route.State:
		build_next_step(focused_route)

func get_next_step_options() -> Array[Vector2]:
	var options : Array[Vector2] = []
	
	
	
	return options

func build_route(route:Route) -> void:
	# used only for skipping frames
	route.change_state(Route.RouteState.Searching)
	
	while Route.RouteState.Searching == route.State:
		build_next_step(route)

func build_next_step(route:Route) -> void:
	var options = get_next_step_options()
	
	# TODO if an option is a shelter, w8 for approval.
	
	if 0 == options.size() && Route.RouteState.Ended != route.State:
		route.change_state(Route.RouteState.Deadend)
		return
	
	var split_routes : Array = filter_next_step_options(route, options)
	
	if ! split_routes.is_empty():
		add_split_routes(split_routes)
	

func filter_next_step_options(route:Route, options:Array[Vector2]) -> Array:
	var tRoutes : Array = []
	var tCount : int = 0
	for option in options:
		var t = RouteStep.new()
		t.Position = options[0]
		if 0 == tCount:
			route.Steps.append(t)
			self.position = t.Position
		else:
			var tSteps = route.Steps.duplicate_deep(Resource.DeepDuplicateMode.DEEP_DUPLICATE_ALL)
			tSteps.append(t)
			tRoutes.append(tSteps)
		tCount += 1
	return tRoutes

func add_split_routes(routes:Array[Route]):
	print(routes)
	print(routes[0])
	Routes.append_array(routes)
