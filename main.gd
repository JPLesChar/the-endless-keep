extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_seal_beacon_1_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$SealBeacon1/BeaconVisual.color = Color("#40E0D0")
		$ExitPortal/PortalVisual.color = Color("#2563EB")
		print("Seal Beacon activated!")


func _on_exit_portal_body_entered(body: Node2D) -> void:
	print("PORTAL SIGNAL FIRED")
	print("Portal detected: ", body.name)
	if body.name == "Player":
		print("Hero entered the portal!")
		
