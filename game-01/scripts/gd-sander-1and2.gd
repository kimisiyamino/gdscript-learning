# 13.07.2026
# Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
# Глава 1: print()
# Глава 2: var, printt(), prints(); + - / % * ** =; 
# Глава 2: int, float, String; const;
# Глава 2: if, bool, true, false, elif, else, #комментарии (ctrl+K)
# Глава 2: and (&&), or (||), not (!); match, _; ternary-if
#
# @name LevSergeev

extends Node2D


# Вызывается, когда узел впервые попадает в дерево сцены.
func _ready() -> void:
	#pass
	
	# # # Глава 1 # # #
	# Метод печати в консоль
	print("Hello Godot 4.7!")
	print("Мир создан!")
	
	# # # Глава 2 # # #
	# Создание переменной
	var number_of_lives = 5
	
	# Методы печати 
	print("number of lives", number_of_lives, "end") # Печатает аргументы без пробела: number of lives5end
	printt("number of lives", number_of_lives, "end") # Печатает аргументы с табуляцией: number of lives	5	end
	prints("number of lives", number_of_lives, "end") # Печатает аргументы с пробелом: number of lives 5 end

	# Изменение переменной
	var fireball_damage = 3
	number_of_lives -= fireball_damage
	prints("new number of lives:", number_of_lives)
	
	# Деление на ноль
	# print(number_of_lives / 0) # ошибка при компиляции: Division by zero error in operator '/'.

	# Самое большое и самое малое число int
	var big_number = 9223372036854775807
	prints("Big Numbeer:", big_number + 1) # Big Numbeer: -9223372036854775808
	
	# Неточность вычислений float > 14 десятичных знаков
	print("%0.20f" % (0.1 + 0.1)) # 0.20000000000000 001000
	print("%0.30f" % (0.1 + 0.1)) # 0.20000000000000 0010000000000000
	
	# String
	print("String1") # Двойные кавычки приняты в GDScript
	print('String2') # тоже можно 
	
	# Константы
	const MAX_LIVES = 5
	number_of_lives += MAX_LIVES
	# MAX_LIVES = 10 # ошибка редактора: Cannot assign a new value to a constant.

	# оператор if
	var is_number_of_lives = number_of_lives < 0
	if is_number_of_lives: # condition в if всегда либо выражение даёщее boolean, либо bool
		print("GAME OVER")
	
	# Вывод значений bool
	print(1 > 0) # true
	print(1 < 0) # false
	
	# elif / else
	var score = 100;
	if score < 100:
		print("score меньше 100")
	elif score > 100:
		print ("score больше 100")
	else:
		print("score = 100") # выполнится только эта часть когда в конструкции if/elif/else
	
	# Логические операторы
	# Можно использовать как старый подход: &&, ||, !; так и новый: and, or, not
	if not ! ! (true && false):
		print(true)

	# Оператор match, несколько условий, по-умолчанию (default, else): _:
	var damage_type = "water"
	match damage_type:
		"fire", "stone": pass 
		"water": pass
		1, 2, 3: pass
		true: pass
		_: pass
	
	# ternary-if (Тернарный оператор)
	if score > 100:
		print("SCORE > 100!")
	else: print("SCORE < 100!")
	# <value> if <condition> else <value>
	print("SCORE > 100!!!") if score > 100 else print("SCORE < 100!!!")
	
