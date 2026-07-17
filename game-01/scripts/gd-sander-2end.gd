# 13.07.2026
# Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
# Глава 2: Упражнения
#
# @name LevSergeev

extends Node

func _ready() -> void:
	# 1. Задание
	# Возьмите следующий скрипт и добавьте оператор if, который проверяет, 
	# достаточно ли у игрока денег, чтобы купить предмет. Если да, 
	# используйте переменные, чтобы вывести «Вы купили зелье за ​​10 золотых монет». 
	# Если у игрока недостаточно денег, выведите «У вас недостаточно денег». 
	# Бонусные баллы, если вы вычислите и выведете новую сумму денег игрока после 
	# покупки предмета. Строка, которая говорит randi() % 6 + 5, просто генерирует 
	# случайное значение переменной item_cost между 5 и 10, 
	# в которой хранится стоимость предмета:
	var amount_of_player_money = 5 # Деньги игрока
	var item_cost = randi() % 6 + 5 # Стоимость от 5 до 11 (0+5 6+5)
	var item_name = "Зелье" # Название предмета Potion
	
	# # # Ваш код:
	print("Глава 2. Упражнение 1. Покупка зелья.\n\n")
	# Вычисляем остаток после прокупки
	var balance_after_purchase = amount_of_player_money - item_cost
	
	# Если остаток меньше или равен 0 - предмет куплен
	if balance_after_purchase >= 0:
		# Обновляем баланс после покупки предмета
		amount_of_player_money = balance_after_purchase
		prints(item_name, "куплено за", item_cost, "монет.")	
	else:
		prints(item_name, "не куплено. Стоимость", item_name, ":", item_cost, "монет.")	
	
	prints("Осталось на балансе:", amount_of_player_money)		
	
	# 2. Задача 
	# Завершите следующий скрипт всеми возможными комбинациями значений true и false 
	# для операторов and, or и not:
	
	print("Глава 2. Упражнение 2. true and false.\n\n")
	
	# Комбинации and (&&)
	print(true and true) # true
	print(true and false) # false
	print(false and true) # false
	print(false and false) # false
	# Комбинации or (||)
	print(true or true) # true
	print(false or true) # true
	print(true or false) # true
	print(false or false) # false
	# Комбинации not
	print(not true) # false
	print(not false) # true
