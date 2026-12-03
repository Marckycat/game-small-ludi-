class_name HeroeData
extends Resource

@export var nombre := "Heroe"
@export var textura : Texture2D
@export var stats : Array[HeroeCharacter] 

func valor_de(tipo: HeroeCharacter.DataHeroe) -> int:
	for s in stats:
		if s.Heroe == tipo:
			return s.Valor
	return 0
