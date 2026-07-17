## 14.07.2026
## Сандер Ванхов - Изучение GDScript путём разработки игры с помощью Godot 4  - 2024
## Глава 3: массивы (Array) [], .append(), .append_array(), .find(), .remove_at(), .erase()
## Глава 3: цикл for, in, Array.size(), range(), printraw()
## Глава 3: цикл while, операторы continue, break
## 
## LevSergeev
## F5 - главная сцена / F6 - текущая сцена

extends Node2D

func _init() -> void:
	
	# Объявление массива
	var inventory = [
		"Ружьё",
		"Патроны для ружья х4",
		"Нож",
		"Аптечка маленькая"
	]
	
	# Вывод разных элементов массива
	print(inventory) # ["Ружьё", "Патроны для ружья х4", "Аптечка маленькая"]
	print(inventory[2]) # Нож
	var index = 1
	print(inventory[index]) # Патроны для ружья х4
	
	# Обращение к несуществующему индексу массива
	#print(inventory[55]) # Ошибка на стадии компиляции: Invalid access of index '3' on a base object of type: 'Array'.
	
	# Последний элемент массива
	print(inventory[-1])  # Аптечка маленькая
	
	# Объявление массива с элементами разных типов данных
	var arr1 = [
		345, # int
		"String", # String
		true # bool
	]
	
	var set_of_words = "abcdefg";
	print(set_of_words[3]) # d
	
	# Добавление элемента в массив
	inventory.append("Пистолет")
	
	var loot : Array = [
		"Патроны для ружья х4", 
		"Аптечка маленькая",
		"Патроны для пистолета х10"
	] 
	
	# Добавление массива к массиву
	inventory.append_array(loot)
	
	# .find() - возвращает индекс первого найденного элемента. Если элемент не найдет, то будет -1
	# .remove_at() - удалить элемент по индексу
	inventory.remove_at(inventory.find("Аптечка маленькая"))
	
	# find() + remove_at(), ничего не возвращает, безопасное удаление
	inventory.erase("Автомат")
	
	# Разница от Python, указывая тип явно, мы не сможем положить в переменную другой тип
	# var x : int = 5
	# x = "sdfds"

	# Цикл for
	
	print("\n Инвентарь.")
	for item in inventory:
		print("У вас есть: ", item)

	# range()
	var nums = range(7) # Возвращает массив [0,1,2,3,4,5,6]
	for i in nums: print(i) # 0\n1\n2\n3\n...
	for i in "nums": print(i) # n u m s 
	
	# Вывод элементов по индексу, .size() 
	for i in range(inventory.size()):
		print(i + 1, ". ", inventory[i], " = Индекс: [", i, "]")
		
	# range от 10 до 19
	var str_no_line : String = ""	
	for i in range(10, 20): 
		printraw(i) # вывод без \n но в системную консоль ОС
		str_no_line += str(i) + " " # способ вывести в консоль в одну строку, путём конкатенации строк
		 
	print(str_no_line)
	
	# range c Шагом (шаг может быть и отрицательным - в обратную сторону)
	for i in range(0, 10, 2):
		print(i) # 0, 2, 4, 6, 8
		
	# Цикл While
	
	while inventory.size() > 5:
		inventory.remove_at(0)
	
	# Пример break
	while true:
		while true:
			while true:
				while true:
					print("Бесконечность 4-ого измерения... ")
					break
				break
			break
		break
	print("Я побывал в гибер-кубе...")
	
	# Пример continue
	for i in range(5):
		if i == 2:
			continue
		print(i)
		
	## 1. Переписываем код без continue
	#var inventor = ["Ботинки", "Банан", "Бинты"]
	#for item in inventor:
		#if item == "Банан":
			#continue
		#print(item)
	
	var inventor = ["Ботинки", "Банан", "Бинты"]
	for item in inventor:
		if item != "Банан":
			print(item)
			
	## 2. Переписываем код без break
	
	#var invento = ["Ботинки", "Бинты", "Бананы", "Краги", "Гогглы"]
	#while invento.size() > 3:
		#if invento[0] == "Бананы":
			#break
		#prints("Удаляем ", invento[0])
		#invento.remove_at(0)
		
	var inv = ["Ботинки", "Бинты", "Бананы", "Краги", "Гогглы"]
	while inv.size() > 3 and inv[0] != "Бананы":
		prints("Удаляем ", inv[0])
		inv.remove_at(0)
