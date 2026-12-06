class_name NpcGenerator
extends RefCounted

var database: NpcDatabase

@warning_ignore("shadowed_variable")
func _init(database: NpcDatabase):
	self.database = database

func generate_Sprites() -> String:
	return database.sprites.pick_random()

func generate_names() -> String:
	return database.name.pick_random()

func generate_possessed() -> bool:
	return randi_range(0, 1) == 1

@warning_ignore("shadowed_variable")
func generate_dialogues(possessed: bool) -> DialogueBlock:
	if possessed:
		return _draw_from_bag(GameState.possessed_dialogue_bag, database.possessedDialogue)
	else:
		return _draw_from_bag(GameState.normal_dialogue_bag, database.normalDialogue)

func _draw_from_bag(bag: Array[DialogueBlock], source: Array[DialogueBlock]) -> DialogueBlock:
	if bag.is_empty():
		bag.append_array(source)
		bag.shuffle()
		if bag.size() > 1 and bag.back() == GameState.last_dialogue:
			bag.push_front(bag.pop_back())
	var block: DialogueBlock = bag.pop_back()
	GameState.last_dialogue = block
	return block

func generate_npc() -> NpcData:
	var npc = NpcData.new()
	
	npc.Initiate_Name(generate_names()) 
	npc.Initiate_Possessed(generate_possessed())
	npc.Initiate_Dialogue(generate_dialogues(npc.possessed))
	npc.Initiate_Sprite(generate_Sprites())
	return npc
