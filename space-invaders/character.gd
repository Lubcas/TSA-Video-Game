extends Sprite2D
#Author Mateen Alawi, Date December 7th 2025
#This is the code for the Character of Space Angels


#This is the speed constant, this controls the speed of the character
const SPEED: float = 100
#This is a container for the x and y values called a Vector2
var vel := Vector2(0,0)



#This function is a more efficient way to stor character movement
func _physics_process(delta: float) -> void:
	#Checks which input is being pressed then updates the corresponding value with the speed constant
	if(Input.is_action_pressed("move_left")):
		vel.x = -SPEED
	elif (Input.is_action_pressed("move_right")):
		vel.x = SPEED 
	elif(Input.is_action_pressed("move_up")):
		vel.y = -SPEED
	elif (Input.is_action_pressed("move_down")):
		vel.y = SPEED
	position+=vel*delta
