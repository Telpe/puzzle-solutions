extends Node2D
const Route = preload("res://Assets/2026/Route.gd")
const RouteStep = preload("res://Assets/2026/RouteStep.gd")
@export var ID : String = ""
@export var MoveSpeed : int = 1
@export var Routes : Array[Route] = []

var focused_route : Route = null
var ray : RayCast2D
var done :bool = false
var last_step_time :int = Time.get_ticks_usec()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ray = $RayCast2D
	
	create_and_focus_new_route()
	decide_focused_route()

func create_and_focus_new_route() -> void:
	focused_route = Route.new()
	Routes.append(focused_route)
	
	var tStep = RouteStep.new()
	tStep.Position = self.position
	focused_route.Steps.append(tStep)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if ! done:
		if 240000 < Time.get_ticks_usec() - last_step_time:
			last_step_time = Time.get_ticks_usec()
		else:
			return
			
		if null != focused_route && Route.RouteState.Searching == focused_route.State:
			build_next_step(focused_route)
			decide_focused_route()
			if null == focused_route:
				calc_result()
				done = true

func calc_result() -> void:
	pass

func decide_focused_route() -> void:
	if null == focused_route || Route.RouteState.Searching != focused_route.State:
		var index_of_route : int = Routes.rfind_custom(is_route_paused.bind())
		if "H1"==ID:
			print("index of last paused route: "+str(index_of_route))
		if -1 != index_of_route:
			focused_route = Routes[index_of_route]
			self.position = focused_route.Steps[-1].Position
			focused_route.change_state(Route.RouteState.Searching)
		else:
			focused_route = null

func is_route_paused(route:Route) -> bool:
	if Route.RouteState.Paused == route.State:
		return true
	return false

func get_next_step_options(for_route : Route) -> Array[Vector2]:
	var options : Array[Vector2] = []
	var directions:Array[Vector2] = [Vector2.UP * MoveSpeed, Vector2.RIGHT * MoveSpeed, Vector2.DOWN * MoveSpeed, Vector2.LEFT * MoveSpeed]
	var collisions : Array[Object] = []
	
	for direction in directions:
		collisions.append(get_collision_option(direction))
		
		if null == collisions[-1]:
			if !position_is_on_route(self.position + direction, for_route):
				options.append(self.position + direction)
		elif collisions[-1] is Y26D10Shelter:
			options = [self.position + direction]
			for_route.change_state(Route.RouteState.Ended)
			return options
		
	return options

func get_collision_option(direction:Vector2) -> Object:
	ray.target_position = direction
	ray.force_raycast_update()
	return ray.get_collider()

func build_next_step(route:Route) -> void:
	var options : Array[Vector2] = get_next_step_options(route)
	
	# TODO if an option is a shelter, w8 for approval.
	
	
	
	if 0 == options.size() && Route.RouteState.Ended != route.State:
		end_route(route, Route.RouteState.Deadend)
		return
	
	var split_routes : Array[Route] = filter_next_step_options(route, options)
	
	if ! split_routes.is_empty():
		add_split_routes(split_routes)
	
	if "H1" == ID:
		print(ID)
		print("Options: " + str(options.size()))
		if ! split_routes.is_empty():
			print("Split routes:" + str(split_routes.size()))
			print(split_routes)
		print("Routes:" + str(Routes.size()))
		for r in Routes:
			print(str(Route.RouteState.keys()[r.State]))
		print()
		
	
func end_route(route:Route, end_state:Route.RouteState) -> void:
	route.change_state(end_state)

func filter_next_step_options(route:Route, options:Array[Vector2]) -> Array[Route]:
	var tRoutes : Array[Route] = []
	var tCount : int = 0
	for option in options:
		var t = RouteStep.new()
		t.Position = option
		if 0 == tCount:
			route.Steps.append(t)
			self.position = t.Position
		else:
			var tRoute : Route = Route.new()
			tRoute.Steps = route.Steps.duplicate_deep(Resource.DeepDuplicateMode.DEEP_DUPLICATE_ALL)
			tRoute.Steps.append(t)
			tRoutes.append(tRoute)
		tCount += 1
	return tRoutes

func position_is_on_route(aPosition:Vector2, route: Route) -> bool:
	for index in range(route.Steps.size() - 1, -1,-1):
		if aPosition == route.Steps[index].Position:
			return true
	return false

func add_split_routes(routes:Array[Route]) -> void:
	Routes.append_array(routes)
