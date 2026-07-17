## 15.07.2026
## Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
## Глава 3: словари Dictionary, .string get() ["key"] erase() has() values()
## Глава 3: динамическое добавление, тип данных (объект) null
## LevSergeev
## F5 - главная сцена / F6 - текущая сцена
extends Node2D

func _init() -> void:
	print({"Ключ": "Значение"})
	
	# СЛОВАРЬ
	var user : Dictionary = {
		"name": "Default",
		"age": 123,
		"inventory": { 
			"item01": "empty", 
			"item02": true},
		99: false,
		true: false,
		false: true
	}
	
	# Обращение по ключу к элементу
	print(user[true])
	
	# Обращение по ключу к элементу
	print(user["age"])
	print(user.age) # Если ключ строка - то можно обратиться через оператор .
	# Ещё примеры
	print(user.inventory)
	print(user.inventory.item01)
	
	# Динамическое добавление нового ключа в мутабельный Словарь
	user["new key"] = 4754
	
	# Попытка обратиться к несуществующему элементу Словаря заканчивается ошибкой
	#print(user[]) # Invalid access to property or key 'tue' on a base object of type 'Dictionary'.
	
	# has() -> есть ли элемент? true/false
	if user.has(99):
		print(user[99])
		user.erase(99)
	print({})
	
	# Печать ключей или ключей и значений
	for key in user:
		print(key, " : ", user[key])
		
	# Печать значений
	for value in user.values():
		print(value)	
	
	# Метод values() возвращает массив значений Словаря
	print(user.values()) # ["Default", 123, { "item01": "empty", "item02": true }, false, true, 4754]

	# Безопасное получение объекта из словаря, если его нет то будет равно null
	print(user.get("fsd")) # вернёт null
	
	var cards = [
		{
			"name": "Апельсин",
			"price":150
		},
		{
			"name": "Гранат",
			"price": 180
		},	
		{
			"name": "Клюква",
			"price": 155
		},
	]
	
	# Перебор массива словарей
	for card in cards:
		for item in card:
			print(item, " : ", card[item])
	
	
	
