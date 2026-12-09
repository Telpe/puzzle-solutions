class_name Puzzle extends Node3D

signal result_ready(String,int)

var inputdataPathV: String = ""
@export var InputdataPath: String:
	get:
		return inputdataPathV
	set(value):
		inputdataPathV = value
		if self.is_node_ready():
			on_new_inputdata_path()

var resultdataPathV: String = ""
@export var ResultdataPath: String:
	get:
		return resultdataPathV
	set(value):
		resultdataPathV = value
		if self.is_node_ready():
			on_new_resultdata_path()

var resultV: String = ""
@export var Result: String:
	get:
		return resultV
	set(value):
		resultV = value
		ElapsedTime = Time.get_ticks_usec() - ElapsedTime
		on_new_result()

@export var ResultValidation: String = ""
@export var ElapsedTime: int = 0
var inputdata : Array[String] = []


func _run() -> String:
	return ""

func on_new_inputdata_path():
	inputdata.clear()
	ResultValidation = ""
	resultdataPathV = ""
	Result = ""
	var file = FileAccess.open(InputdataPath, FileAccess.READ)
	if file != null:
		var tempStr : String = ""
		while ! file.eof_reached():
			tempStr = file.get_line()
			if !tempStr.is_empty():
				inputdata.append(tempStr)
		file.close()
		if !inputdata.is_empty() && inputdata[-1].is_empty():
			inputdata.remove_at(-1)
		
	ElapsedTime = Time.get_ticks_usec()
	Result = _run()
	

func on_new_resultdata_path():
	var file = FileAccess.open(ResultdataPath, FileAccess.READ)
	ResultValidation = file.get_as_text().strip_edges()
	file.close()

func on_new_result():
	result_ready.emit(Result, ElapsedTime)
