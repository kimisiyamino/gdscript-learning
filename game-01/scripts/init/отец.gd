## 15.07.2026
## Иерархическая последовательность вызова init и ready

extends Node2D

func _init() -> void:
	print("ОТЕЦ Node INIT(): Я ПОЯВИЛСЯ НА СВЕТ!")

func _ready() -> void:
	print("ОТЕЦ Node READY() Я ГОТОВ К БОЮ!")
