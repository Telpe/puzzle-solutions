extends Control

@export var SelectedYear: String
@export var SelectedDay: String
@export var SelectedPart: String	
@export var SubmitSelectionBtn: Button

var years : Array
var days : Array
var parts : Array
var optionYear : OptionButton
var optionDay : OptionButton
var optionPart : OptionButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	optionYear = $Selectors/OptionYear
	optionDay = $Selectors/OptionDay
	optionPart = $Selectors/OptionPart
	SubmitSelectionBtn = $Submit
	set_years()
	set_days()
	set_parts()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func yearChanged(index: int):
	SelectedYear = years[index]
	set_days()
	set_parts()

func dayChanged(index: int):
	SelectedDay = days[index]
	set_parts()
	
func partChanged(index: int):
	SelectedPart = parts[index]

func set_years():
	var yds = dir_contents("res://").Directories.filter(func(filename): return 999 < filename.right(4).to_int() && filename.right(4).to_int() < 10000)
	
	optionYear.clear()
	years.clear()
	
	for yeardir in yds:
		years.append("res://"+yeardir)
	years.sort()
	years.reverse()

	var ydc = 0
	for yeardir in years:
		optionYear.add_item(yeardir.right(4), ydc)
		ydc += 1
	
	optionYear.select(0)
	SelectedYear = years[0]

func set_days():
	var yeardir = years[optionYear.get_selected_id()] + "/"
	var dds = dir_contents(yeardir).Directories.filter(func(filename): return 0 < filename.right(3).to_int())
	
	optionDay.clear()
	days.clear()
	
	for daydir in dds:
		days.append(yeardir+daydir)
	days.sort()
	days.reverse()

	var ddc = 0
	for daydir in days:
		optionDay.add_item(str(daydir.right(3).to_int()), ddc)
		ddc += 1
	optionDay.select(0)
	SelectedDay = days[0]

func set_parts():
	var daydir = days[optionDay.get_selected_id()] + "/"
	var pfs = dir_contents(daydir).Files.filter(func(filename): return filename.right(4) == "tscn")
	
	optionPart.clear()
	parts.clear()

	for partfile in pfs:
		parts.append(daydir+partfile)
	parts.sort()
	parts.reverse()

	var pfc = 0
	for partfile in parts:
		optionPart.add_item(partfile.rsplit(".", false, 1)[0][-1], pfc)
		pfc += 1
	if ! parts.is_empty():
		optionPart.select(0)
		SelectedPart = parts[0]

func dir_contents(path):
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
