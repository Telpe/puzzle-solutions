extends Node3D

var changeSceneBtn : int
var changeDatasetBtn: int
var resultReadyEvent: int
var activeScene : Node = null

func _ready() -> void:
	changeSceneBtn = $TaskSelector.SubmitSelectionBtn.pressed.connect(on_change_scene_request)
	changeDatasetBtn = $DataSelector.SubmitSelectionBtn.pressed.connect(on_change_data_request)
	
func on_change_scene_request():
	if activeScene != null:
		if activeScene is Puzzle:
			activeScene.result_ready.disconnect(on_result_ready)
		self.remove_child(activeScene)
		activeScene.queue_free()
		activeScene = null
	$DataSelector.SelectedDatafile = ""
	activeScene = load_scene($TaskSelector.SelectedPart)
	if ! activeScene :
		print("Error loading scene ", $TaskSelector.SelectedPart)
	else:
		self.add_child(activeScene)
		if activeScene is Puzzle:
			resultReadyEvent = activeScene.result_ready.connect(on_result_ready)
		$DataSelector.DatafolderPath = $TaskSelector.SelectedDay
	if ! activeScene is Puzzle:
		print("!Warning: Loaded scene is not a Puzzle")
	
func load_scene(path) -> Node:
	var result : Node = null
	if ResourceLoader.exists(path) :
		result = ResourceLoader.load(path).instantiate()
	return result

func on_change_data_request():
	if activeScene is Puzzle:
		
		var dataFile = $DataSelector.SelectedDatafile
		
		if dataFile.containsn("test"):
			var tempA = dataFile.rsplit(".", false, 1)
			var tempB = tempA[0] + "-result." + tempA[1]
			if FileAccess.file_exists(tempB):
				activeScene.ResultdataPath = tempB
				$Results/VBoxContainer/HBoxValidation/Validation.text = activeScene.ResultValidation
			else:
				print("Error: Expecting test files to be paired with a [testFilename]-result file.")
				
		activeScene.InputdataPath = dataFile
		
func on_result_ready(result:String, delta:int) -> void:
	$Results/VBoxContainer/HBoxCalculated/Calculated.text = result
	$Results/VBoxContainer/HBoxDeltatime/Deltatime.text = str(delta)
