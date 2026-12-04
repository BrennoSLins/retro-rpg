extends Node

# Enums
enum TargetType {
	SINGLE_ENEMY,
	ALL_ENEMIES,
	SINGLE_ALLY,
	ALL_ALLIES,
	SELF
}

enum Elements {
	PHYS,
	FIRE,
	ICE,
	ELEC,
	WIND,
	LIGHT,
	DARK,
	ETHER
}

enum BattleState {
	PLAYER_TURN,
	SELECTING_ACTION,
	SELECTING_TARGET,
	ENEMY_TURN,
	VICTORY,
	DEFEAT
}

enum ItemType {
	FOOD_ITEM,
	COMBAT_ITEM,
	KEY_ITEM,
	CRAFTING_MATERIAL,
}

enum ItemBehavior {
	DAMAGE,
	HEAL,
	BUFF,
	NON_COMBAT
}
enum CharacterStats {
	HP,
	MP
}
enum CharacterAttributes {
	STR, # 0
	DEF, # 1
	INT, # 2
	AGI, # 3
	CON, # 4
	DEX # 5
}
