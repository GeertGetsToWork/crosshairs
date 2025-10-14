extends CanvasLayer

#defines
const POINTSPEASENTALIVE : int = 50
const POINTSMONSTERSKILLED : int = 100
const POINTSPEASENTSSURVIVED : int = 200

#variables
var atStartPeasents : int
var atStartMonsters : int
var hunterPeasentKills : int = 0

func _ready() -> void:
	var monsters = get_tree().get_node_count_in_group("monster")/2
	atStartMonsters = monsters
	var peasents = get_tree().get_node_count_in_group("peasent")/2
	atStartPeasents = peasents
	var total = peasents + monsters
	
	#$huntGUI/HBoxContainer/number_list/monster_number.text = str(monsters)
	#$huntGUI/HBoxContainer/number_list/total_number.text = str(total)

func _process(delta: float) -> void:
	var monsters = get_tree().get_node_count_in_group("monster")/2
	var peasents = get_tree().get_node_count_in_group("peasent")/2
	var total = peasents + monsters
	
	#$huntGUI/HBoxContainer/number_list/monster_number.text = str(monsters)
	#$huntGUI/HBoxContainer/number_list/total_number.text = str(total)
	
	if(monsters <= 0):
		print("you win")
		score_calculate(peasents, monsters)
		get_tree().paused = true
		$endScreen.visible = true
	if(peasents <= 0):
		print("you lose")
		score_calculate(peasents, monsters)
		get_tree().paused = true
		$endScreen/HBoxContainer/VBoxContainer/screenTitel.text = "\n\n\nConstract failed"
		$endScreen/HBoxContainer/VBoxContainer/screenTitel.label_settings.font_color = Color(0.69,0,0,1)
		$endScreen.visible = true

func score_calculate(peasentsLeft, monstersLeft):
	var peasentScore = peasentsLeft * POINTSPEASENTALIVE
	var monsterScore = (atStartMonsters - monstersLeft) * POINTSMONSTERSKILLED
	$endScreen/HBoxContainer/VBoxContainer/peasentContainer/result.text = str(peasentScore/POINTSPEASENTALIVE)
	$endScreen/HBoxContainer/VBoxContainer/peasentContainer/total.text = str(atStartPeasents)
	$endScreen/HBoxContainer/VBoxContainer/monsterContainer/result.text = str(monsterScore/POINTSMONSTERSKILLED)
	$endScreen/HBoxContainer/VBoxContainer/monsterContainer/total.text = str(atStartMonsters)
	print(peasentsLeft)
	print(monstersLeft)
	print(peasentScore)
	print(monsterScore)
	var deltaPeasents = atStartPeasents - peasentsLeft
	print(deltaPeasents)
	var grade : float = ((atStartMonsters  - monstersLeft) * POINTSMONSTERSKILLED) + ((atStartPeasents - deltaPeasents) * POINTSPEASENTALIVE) 
	print(grade)
	var maxGrade : float = atStartMonsters * POINTSMONSTERSKILLED + atStartPeasents * POINTSPEASENTALIVE
	print(maxGrade)
	$endScreen/HBoxContainer/VBoxContainer/endResult/result.text = str(grade)
	$endScreen/HBoxContainer/VBoxContainer/endResult/total.text = str(maxGrade)
	
	grade = (grade/maxGrade) * 100.0
	if(grade >= 95):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "S"
	elif(grade >= 85):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "A"
	elif(grade >= 70):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "B"
	elif(grade >= 60):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "C"
	elif(grade >= 50):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "D"
	elif(grade >= 30):
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "E"
	else:
		$endScreen/HBoxContainer/VBoxContainer/gradeContainer/result.text = "F"
	pass
