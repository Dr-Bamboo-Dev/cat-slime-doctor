extends Node

signal day_started
signal day_ended

var second: float
var minute: float
var hour: int
var clock_speed: float = 10.0
var is_day: bool = true


func _process(delta: float) -> void:
	if not is_day:
		return
	if hour == 0 and minute == 0.0:
		day_started.emit()
		print("day started")
	minute += delta * clock_speed
	if minute >= 60.0:
		minute = 0
		hour += 1
	if hour >= 12:
		is_day = false
		day_ended.emit()
		print("day ended")
