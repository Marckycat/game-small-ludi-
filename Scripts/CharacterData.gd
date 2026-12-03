class_name HeroeCharacter
extends Resource

enum DataHeroe { Health , Power, Stamina, Mana }

@export var Heroe : DataHeroe
@export var Valor := 1

func color() -> Color:
	match Heroe:
		DataHeroe.Health: 
			return Color("e05555")
		DataHeroe.Power: 
			return Color(1, 0.84313726, 0, 1)
		DataHeroe.Stamina:
			return Color(0, 1, 0, 1)
		DataHeroe.Mana:
			return Color(0.19, 0.25, 1, 1)
	return Color.WHITE
