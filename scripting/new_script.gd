@tool
extends EditorScript

enum Race { HOBBIT, ELF, HUMAN, DWARF, ORC, WIZARD}

func ident(race: Race):
	match race: 
		Race.HOBBIT:
			print("Hobbit")
		Race.DWARF:
			print("DWARF")
		_:
			print("other")


func _run() -> void:
	var aragorn = Race.HUMAN
	var gimli = Race.DWARF
	var frodo = Race.HOBBIT
	
	ident(aragorn)
	ident(gimli)
	ident(frodo)
	const hero: String = "Superman"
	print(hero)
