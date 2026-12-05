class_name CharacterNPC
extends Heroe

func turno(objetivos: Array):
	var lives = objetivos.filter(func(h): return h.its_a_live())
	if lives.is_empty():
		return
	lives.pick_random().damage_received(damage_base())
