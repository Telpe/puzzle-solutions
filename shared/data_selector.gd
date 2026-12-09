extends Control

@export var SubmitSelectionBtn: Button
@export var SelectedDatafile: String
@export var DatafileOptionsBtn: OptionButton = null
var datafolderPathV: String = ""
@export var DatafolderPath: String:
	get:
		return datafolderPathV
	set(value):
		datafolderPathV = value
		if self.is_node_ready():
			set_datafile_options()

var datafiles : Array

func _ready() -> void:
	DatafileOptionsBtn = $OptionDatafile
	if !datafolderPathV.is_empty():
		set_datafile_options()
	SubmitSelectionBtn = $SubmitButton
	DatafileOptionsBtn.item_selected.connect(datafile_selection_changed)
	
func set_datafile_options() -> void:
	var dfs = dir_contents(DatafolderPath).Files.filter(func(filename): return filename.right(3) == "txt" && !filename.containsn("result"))
	
	DatafileOptionsBtn.clear()
	datafiles.clear()

	for datafile in dfs:
		datafiles.append(DatafolderPath + "/" + datafile)
	datafiles.sort()
	datafiles.reverse()

	var dfc = 0
	for datafile in datafiles:
		DatafileOptionsBtn.add_item(datafile.rsplit(".", false, 1)[0].rsplit("/", false, 1)[1], dfc)
		dfc += 1
	if ! datafiles.is_empty():
		DatafileOptionsBtn.select(0)
		SelectedDatafile = datafiles[0]
	
func datafile_selection_changed(index:int) -> void:
	SelectedDatafile = datafiles[index]
	
func dir_contents(path) -> DirContent:
	var dir = DirAccess.open(path)
	var dc = DirContent.new()
	
	if dir:
		
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				dc.Directories.append(file_name)
			else:
				dc.Files.append(file_name)
			file_name = dir.get_next()
	else:
		print("An error occurred when trying to access the path.")
	
	return dc
