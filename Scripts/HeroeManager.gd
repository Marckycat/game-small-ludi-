class_name HeroesManager
extends Node

signal heroe_selectioned(heroe)
signal team_defeat

@export var datos: Array[HeroeData]

var heroes: Array[Heroe] = []
var indice := 0

func _ready():
	for d in datos:
		var h = Heroe.new()
		h.name = d.nombre
		h.data = d
		add_child(h)
		h.dead.connect(_on_dead)
		heroes.append(h)
	selectioned(0)

func activo() -> Heroe:
	return heroes[indice]

func selectioned(i: int):
	indice = clampi(i, 0, heroes.size() - 1)
	heroe_selectioned.emit(activo())

func next():
	for paso in heroes.size():
		var i = (indice + 1 + paso) % heroes.size()
		if heroes[i].its_a_live():
			selectioned(i)
			return

func _on_dead(_h):
	if heroes.all(func(h): return not h.its_a_live()):
		team_defeat.emit()
	elif not activo().its_a_live():
		next()
