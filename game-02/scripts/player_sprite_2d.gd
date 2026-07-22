## 22.07.2026
## Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
## Глава 6: Node2d, Sprite2D, Label, Фильтр текстур по умолчанию Nearest/Linear (Project Settings -> Rendering -> textures)
## Глава 6: clamp(), $ - обращение к узлу, str(), кэширование, @onready, @export
## Глава 6: Геттеры/Сеттеры get set, is_instance_valid(), @export_range(min, max)
## Глава 6: Project Settings -> Rendering -> Environment
## Глава 6: Polygon2D
## LevSergeev

extends Node2D
 
@export var MAX_HEALTH: int = 10 # Максимальное здоровье const
@export var player_name: String = "Leo" # Имя игрока
@export_range(0, 10) var damage: float = 10

# get - вызывается при каждом обращении к переменной 
# set - вызывается при каждом присвоении нового значение переменной, в том числе set будет вызываться во время запущенной сцены
@export var health: int = 10: # Текущее здоровье
	get:
		return health
	set(new_value):
		health = clamp(new_value, 0, MAX_HEALTH)
		update_health_label() # Обновляем HealthLabel

# Закешированный объект
# Аннотация @onready - запускается перед _ready()
@onready var _health_label : Label = $HealthLabel

# Функция изменения здоровья
func add__health_points(difference: int) -> void:
		## clamp()
		# 1
		# health += difference
		# health = clamp(health, 0, MAX_HEALTH)
		# 2
		# health = clamp(health + difference, 0, MAX_HEALTH) # clapm(значение, минимум, максимум) - ограничитель
		# update_health_label()
		# 3
		# clamp это: 
		# health += difference
		# if health < 0:
		# 	health = 0
		# elif health > MAX_HEALTH:
		# 	health = MAX_HEALTH
		
		health = health + difference

# Обновляем лейлб HealthLabel
func update_health_label():
	# Проверяем есть ли ссылка на $HealthLabel
	if not is_instance_valid(_health_label):
		return
	
	# $HealthLabel.text = str(health) + "/" + str(MAX_HEALTH)
	_health_label.text = str(health) + "/" + str(MAX_HEALTH) # Используем кэшированное значение $
	
func _ready() -> void:
	update_health_label() # Первый запуск сцены
	# add__health_points(-50)
