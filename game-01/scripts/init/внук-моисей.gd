## 15.07.2026
## Иерархическая последовательность вызова init и ready

extends Node2D

func _init() -> void:
	print("Внук Иакова Node INIT(): Я ПОЯВИЛСЯ НА СВЕТ!")

func _ready() -> void:
	print("Внук Иакова Node READY() Я ГОТОВ К БОЮ!")
