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
	if body.name == "Player":
		if $ExitPortal/PortalVisual.color == Color("#2563EB"):
			$VictoryLayer/VictoryFlash.visible = true
			var flash = $VictoryLayer/VictoryFlash
			flash.modulate.a = 1.0
			var tween = create_tween()
			tween.tween_property(flash, "modulate:a", 0.0, 1.5)
			tween.tween_callback(func(): flash.visible = false)
			print("Hero escaped!")
