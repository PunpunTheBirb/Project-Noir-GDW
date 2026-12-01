extends Control



@onready var feedback_label1: Label = $"CanvasLayer/SubmitButton/Feedback Label"
@onready var feedback_label2: Label = $"CanvasLayer/SubmitButton/Feedback Label2"
@onready var feedback_label3: Label = $"CanvasLayer/SubmitButton/Feedback Label3"

@onready var line_edit1: LineEdit = $CanvasLayer/HBoxContainer/LineEdit
@onready var line_edit2: LineEdit = $CanvasLayer/HBoxContainer2/LineEdit
@onready var line_edit3: LineEdit = $CanvasLayer/HBoxContainer3/LineEdit


var correct_answers1 = [ "13", "13th", "thirteen", "thirteenth" ]
var correct_answers2 = ["he cheated", "disrespected the mob", "brass knuckles"]
var correct_answers3 = ["boyfriend", "lovers", "lovers"]
func _ready():
	feedback_label1.text = ""
	feedback_label2.text = ""
	feedback_label3.text = ""

func _on_submit_button_pressed():
	var player_answer1 = line_edit1.text.strip_edges().to_lower()
	var player_answer2 = line_edit2.text.strip_edges().to_lower()
	var player_answer3 = line_edit3.text.strip_edges().to_lower()
	
	if player_answer1 in correct_answers1:
		feedback_label1.text = "Question 1 Correct!"
		feedback_label1.modulate = Color.GREEN
	if player_answer2 in correct_answers2:
		feedback_label2.text = "Question 2 Correct!"
		feedback_label2.modulate = Color.GREEN
	if player_answer3 in correct_answers3:
		feedback_label3.text = "Question 3 Correct!"
		feedback_label3.modulate = Color.GREEN


	if player_answer1 not in correct_answers1:
		feedback_label1.text = "Question 1 Wrong!"
		feedback_label1.modulate = Color.RED
	if player_answer2 not in correct_answers2:
		feedback_label2.text = "Question 2 Wrong!"
		feedback_label2.modulate = Color.RED
	if player_answer3 not in correct_answers3:
		feedback_label3.text = "Question 3 Wrong!"
		feedback_label3.modulate = Color.RED
