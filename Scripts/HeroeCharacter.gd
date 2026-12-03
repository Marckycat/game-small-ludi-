class_name Heroe
extends Node

signal stat_changed(tipo, actual, max)
signal dead(heroe)

@export var data : HeroeData

var actual := {}
var max := {}

func _ready():
	if data:
		iniciar(data)

func iniciar(d: HeroeData):
	data = d
	for tipo in HeroeCharacter.DataHeroe.values():
		max[tipo] = d.valor_de(tipo)
		actual[tipo] = max[tipo]

func its_a_live() -> bool:
	return actual[HeroeCharacter.DataHeroe.Health] > 0

func damage_base() -> int:
	return actual[HeroeCharacter.DataHeroe.Power]

func damage_received(cantidad: int):
	_cambiar(HeroeCharacter.DataHeroe.Health, -cantidad)
	if not its_a_live():
		dead.emit(self)

func cure(cantidad: int):
	_cambiar(HeroeCharacter.DataHeroe.Health, cantidad)

func spend(tipo: HeroeCharacter.DataHeroe, cantidad: int) -> bool:
	if actual[tipo] < cantidad:
		return false
	_cambiar(tipo, -cantidad)
	return true

func recover(tipo: HeroeCharacter.DataHeroe, cantidad: int):
	_cambiar(tipo, cantidad)

func _cambiar(tipo, delta: int):
	actual[tipo] = clampi(actual[tipo] + delta, 0, max[tipo])
	stat_changed.emit(tipo, actual[tipo], max[tipo])
