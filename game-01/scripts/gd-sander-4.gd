## 15.07.2026, 17.07.2026
## Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
## Глава 4: Функции: func, аргументы, необязательные аргументы, pass, -> void, return
## Глава 4: Классы, class, new(), Pascal case, extends, _init(), super(), class_name
## Глава 4: Variant, Object, PI
## Глава 4: Указание типа переменных и массива, :=,
## Глава 4: ООП- наследование, инкапсуляция, полиморизм, абстракция; переопределение метода - правило.
## LevSergeev
## F1 - поиск

# class_name - регистрирует скрипт как глобальный тип данных (класс) в движке.
class_name MyNode
extends Node2D

# Глобальная переменная (автозагрузка, autoloads)
var x = 1

func _ready() -> void:
	print("x", x)
	
	## Функции
	var min_num : int = minimum(5, 2)
	print(min_num)
	say_hello("Alex") # Вызов функции с одним параметром, второй будет использоваться default
	say_hello("Leo", "new password") # Вызов функции с двумя парамтерами
	
	## Классы
	var enemy01 : Enemy = Enemy.new() # Создание объекта класса
	enemy01.take_damage(10)
	print(enemy01.damage)
	print(Enemy.new()) # <RefCounted#-9223372008719383037>
	
	print(BuffEnemy.new().health)

	print(sin(PI))
	
	
# Функция вычисления минимального числа из двух
func minimum(value1 : int, value2 : int) -> int:
	if value1 < value2:
		return value1
	else:
		return value2

# Функция приветствия
func say_hello(login : String, password : String = "1234") -> void:
	print("Hello ", login, "! Your password: ", password)
	
# Класс Противник (поля класса (состояние), поведение класса (функции))
# Именование в стиле Pascal case
class Enemy:
	var damage : int = 5
	var health : int = 10
	
	func _init():
		print("Enemy создан")
	
	func take_damage(amount : int) -> void:
		health -= amount
		if(health <= 0):
			die()
	
	func die():
		print("enemy is die!")

# Наследование
class BuffEnemy extends Enemy:
	var _weapon : String = "Меч" # приватная переменная (соглашение _)
	# Конструктор
	func _init(): # В GDScript не вызывается конструктор родителя по умолчанию
		# super() # Принудительный вызов родительского конструктора
		print("BuffEnemy создан")
		health = 100 # В конструкторе переопределяются значения переменных
