extends RefCounted
class_name VampireCharacterProfile

const CLASS_HUMAN: StringName = &"human"
const CLASS_VAMPIRE: StringName = &"vampire"
const CLASS_WEREWOLF: StringName = &"werewolf"


static func is_valid_class(selected_class: StringName) -> bool:
	return (
		selected_class == CLASS_HUMAN
		or selected_class == CLASS_VAMPIRE
		or selected_class == CLASS_WEREWOLF
	)


static func defaults_for(selected_class: StringName) -> Dictionary:
	match selected_class:
		CLASS_HUMAN:
			return {
				"class_id": CLASS_HUMAN,
				"class_name": "Humano",
				"resource_name": "Foco",
				"ability_name": "Disparo Tático",
				"max_health": 115.0,
				"max_resource": 80.0,
				"resource_regen": 1.5,
				"strength": 8,
				"agility": 7,
				"endurance": 8,
				"intelligence": 6,
				"melee_damage": 16.0,
				"melee_range": 2.1,
				"melee_cooldown": 0.55,
				"ability_cost": 25.0,
				"ability_damage": 38.0,
				"ability_range": 18.0,
				"ability_cooldown": 3.0
			}
		CLASS_VAMPIRE:
			return {
				"class_id": CLASS_VAMPIRE,
				"class_name": "Vampiro",
				"resource_name": "Sangue",
				"ability_name": "Toque Predatório",
				"max_health": 100.0,
				"max_resource": 100.0,
				"resource_regen": 0.8,
				"strength": 7,
				"agility": 9,
				"endurance": 6,
				"intelligence": 9,
				"melee_damage": 18.0,
				"melee_range": 2.25,
				"melee_cooldown": 0.5,
				"ability_cost": 25.0,
				"ability_damage": 30.0,
				"ability_range": 5.5,
				"ability_cooldown": 4.0,
				"ability_healing": 24.0
			}
		CLASS_WEREWOLF:
			return {
				"class_id": CLASS_WEREWOLF,
				"class_name": "Lobisomem",
				"resource_name": "Fúria",
				"ability_name": "Ruptura Feral",
				"max_health": 145.0,
				"max_resource": 100.0,
				"resource_regen": 2.0,
				"strength": 10,
				"agility": 6,
				"endurance": 10,
				"intelligence": 4,
				"melee_damage": 22.0,
				"melee_range": 2.45,
				"melee_cooldown": 0.65,
				"ability_cost": 35.0,
				"ability_damage": 34.0,
				"ability_range": 4.75,
				"ability_cooldown": 7.0,
				"feral_duration": 8.0,
				"feral_damage_multiplier": 1.6
			}
		_:
			return {}
