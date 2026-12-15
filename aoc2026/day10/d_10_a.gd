extends Puzzle

var stepSize : int = 32
var offset : Vector2 = Vector2.ZERO

func _run() -> String:
	offset.x = offset.x + ((stepSize - 1) * 0.5)
	offset.y = offset.y + ((stepSize - 1) * 0.5)
	load_maps()
	return ""

func load_maps() -> void:
	var crystal : Resource = ResourceLoader.load("res://Assets/2026/Crystal.tscn")
	var harvester : Resource = ResourceLoader.load("res://Assets/2026/Harvester.tscn")
	var shelter : Resource = ResourceLoader.load("res://Assets/2026/Shelter.tscn")
	
	var linesCount : int = inputdata.size()
	var xPos : int = 0
	var yPos : int = 0
	var mapCount : int = 1
	var map : Node = Node2D.new()
	var lastObject : Node2D = null
	var harvestersAmount:int = 0
	for line in inputdata:
		if ! line.is_empty():
			xPos = 0
			for mapObject in line:
				match mapObject:
					".":
						lastObject = null
					"#":
						lastObject = crystal.instantiate()
						map.add_child(lastObject)
					"S":
						lastObject = shelter.instantiate()
						map.add_child(lastObject)
					"@":
						harvestersAmount += 1
						lastObject = harvester.instantiate()
						lastObject.MoveSpeed = stepSize
						lastObject.ID = "H" + str(harvestersAmount)
						lastObject.name = "Harvester" + str(harvestersAmount)
						map.add_child(lastObject)
				if lastObject:
					lastObject.position.x = xPos * stepSize + offset.x
					lastObject.position.y = yPos * stepSize + offset.y
				xPos += 1
		else:
			if yPos < linesCount - 1:
				$Maps.add_child(map)
				map = Node2D.new()
				mapCount += 1
		yPos += 1
	$Maps.add_child(map)
	print("Maps: " + str(mapCount))
	
func go_find_shelter_harvsesters() -> void:
	pass
