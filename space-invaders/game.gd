extends Area2D
#Author Mateen Alawi, Date December 7th 2025
#This is the code for the Character of Space Angels
@onready var animatedSprite:=$Character #get's our sprite inside of this thing

#This is the speed constant, this controls the speed of the character
const SPEED: float = 300
#This is a container for the x and y values called a Vector2
var vel := Vector2(0,0)
func _process(delta):
	animatedSprite.play("default")
#This function is a more efficient way to stor character movement
func _physics_process(delta: float) -> void:
	vel.x = 0 #zeroes out the values of the x and y of the character so it stops moving
	vel.y = 0
	#Checks which input is being pressed then updates the corresponding value with the speed constant
	if(Input.is_action_pressed("move_left")):
		vel.x = -SPEED
	elif (Input.is_action_pressed("move_right")):
		vel.x = SPEED 
	position+=vel*delta #math go brr to make sure movement works
	#makes sure our character is within the bounds of the screen
	var viewRect:= get_viewport_rect()
	position.x = clamp(position.x, viewRect.position.x,viewRect.end.x) #this is a placeholder as i don't know how big you made your window, you can adjust this to what you need 
	position.y = clamp(position.y,viewRect.position.y,viewRect.end.y)
	
	
