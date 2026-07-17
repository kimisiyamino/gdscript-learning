## 15.07.2026
## Иерархическая последовательность вызова init и ready

extends Node2D

func _init() -> void:
	print("СынИаков Node INIT(): Я ПОЯВИЛСЯ НА СВЕТ!")

func _ready() -> void:
	print("СынИаков Node READY() Я ГОТОВ К БОЮ!")
