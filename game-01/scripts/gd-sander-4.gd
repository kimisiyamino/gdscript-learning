## 15.07.2026
## Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
## Глава 4: Функции: func, аргументы, необязательные аргументы, pass, -> void, return
## LevSergeev
## 
extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var min_num : int = minimum(5, 2)
	print(min_num)
	say_hello("Alex")
	say_hello("Leo", "new password")

func minimum(value1 : int, value2 : int) -> int:
	if value1 < value2:
		return value1
	else:
		return value2

func say_hello(login : String, password : String = "1234") -> void:
	print("Hello ", login, "! Your password: ", password)
