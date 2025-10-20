extends Control

@onready var stats_label = $VBoxContainer/StatsLabel
@onready var vitality_button = $VBoxContainer/HBoxContainer/VitalityButton
@onready var strength_button = $VBoxContainer/HBoxContainer/StrengthButton
@onready var agility_button = $VBoxContainer/HBoxContainer/AgilityButton
@onready var continue_button = $VBoxContainer/ContinueButton

var player: Player

func _ready():
	if GameManager.player:
		player = GameManager.player
	else:
		# Fallback if player is not directly available
		player = Player.new()
		player.vitalidade = GameManager.player_stats_backup.vitalidade
		player.forca = GameManager.player_stats_backup.forca
		player.agilidade = GameManager.player_stats_backup.agilidade
		player.level = GameManager.player_stats_backup.level
		player.xp = GameManager.player_stats_backup.xp
		player.xp_to_next_level = GameManager.player_stats_backup.xp_to_next_level

	update_stats_label()

	vitality_button.pressed.connect(_on_vitality_pressed)
	strength_button.pressed.connect(_on_strength_pressed)
	agility_button.pressed.connect(_on_agility_pressed)
	continue_button.pressed.connect(_on_continue_pressed)
	
	# Player can only choose one upgrade
	vitality_button.disabled = false
	strength_button.disabled = false
	agility_button.disabled = false
	continue_button.visible = false

func update_stats_label():
	stats_label.text = "LEVEL UP! Agora você é nível %d!\n\nXP: %d/%d\n\nEscolha um atributo para melhorar:\n\nVitalidade: %d (HP: %d)\nForça: %d\nAgilidade: %d" % [player.level, player.xp, player.xp_to_next_level, player.vitalidade, player.vitalidade * 10, player.forca, player.agilidade]

func _on_vitality_pressed():
	player.vitalidade += 1
	player.vida = player.vitalidade * 10
	GameManager.player_stats_backup.vitalidade = player.vitalidade
	GameManager.player_stats_backup.vida = player.vida
	GameManager.player_stats_backup.vida_atual = player.vida  # Restaurar vida ao máximo
	GameManager.update_player_vida(player.vida)
	disable_upgrade_buttons()
	update_stats_label()

func _on_strength_pressed():
	player.forca += 1
	GameManager.player_stats_backup.forca = player.forca
	disable_upgrade_buttons()
	update_stats_label()

func _on_agility_pressed():
	player.agilidade += 1
	GameManager.player_stats_backup.agilidade = player.agilidade
	disable_upgrade_buttons()
	update_stats_label()

func disable_upgrade_buttons():
	vitality_button.disabled = true
	strength_button.disabled = true
	agility_button.disabled = true
	continue_button.visible = true

func _on_continue_pressed():
	GameManager.should_restore_position = true
	get_tree().change_scene_to_file("res://maps/Map1Test.tscn")
