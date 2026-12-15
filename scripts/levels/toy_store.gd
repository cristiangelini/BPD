class_name ToyStore
extends Node3D

## The "Juguetería El Trompo Loco" as a place to raid (docs/diseno/allanamiento-jugueteria.md, step 1): a one-floor
## neighborhood toy store on its lot in the city, the front to +Z, with the giant spinning top on the roof and the
## giant teddy bear by the door. The salon has five toy shelves in aisles, the counter with the till, the train table
## with its control box, the collectors' glass case, the block castle and the ball pit; behind it, the storeroom
## (locked with the till's key), don Cucho's workshop and the bathroom. The workshop's back door opens to the fenced
## yard with the delivery van. The shelves' wind-up toys walk off when a cop bumps them (WindUpRig, step 2), and
## whatever is in the ball pit only turns up stirring it (BallPitSpot). Something thrown hard at the glass case cracks
## it (a fine), and at the castle knocks it down in pieces (another fine). Don Cucho works in his workshop and goes
## around the shelves now and then, filling the complaint and listening for the toys; E on the train's lever derails it
## and he puts it back on the track, his back to everything (step 3). Doña Ramona walks the front aisle buying gifts: a
## toy off a shelf (E on it) handed to her buys what she saw (step 4). The case is one of its stories (STORIES), drawn
## with the seed, run by the same RaidCase as the other places (step 5). Every number here is (propuesta).

signal case_cracked
signal castle_fallen

const DOOR_SCENE := preload("res://scenes/props/front_door.tscn")
const SHELF_MODEL := preload("res://assets/models/toy_shelf.glb")
const COUNTER_MODEL := preload("res://assets/models/toy_counter.glb")
const TRAIN_MODEL := preload("res://assets/models/train_table.glb")
const CASTLE_MODEL := preload("res://assets/models/block_castle.glb")
const TEDDY_MODEL := preload("res://assets/models/toy_store_teddy.glb")
const CASE_MODEL := preload("res://assets/models/collector_case.glb")
const PIT_MODEL := preload("res://assets/models/ball_pit.glb")
const CUCHO_SCENE := preload("res://scenes/npc/don_cucho.tscn")
const NOTE_SCENE := preload("res://scenes/props/clue_note.tscn")
## Every story the store can be suspected of (allanamiento-jugueteria.md, "Las historias"): SUSPECT_<id> names it and
## CLUE_SUSPECT_<id> is the clue that hints at it.
const SUSPICION_POOL := ["fake_toys", "phone_plushies", "banned_tops", "impossible_sticker", "money_train",
	"museum_horse"]
const TIP_BRIEFING: PackedStringArray = ["BRIEF_1_1_A", "BRIEF_TOY_TIP_B", "BRIEF_TIP_C", "BRIEF_TOY_TIP_D",
	"BRIEF_TOY_TIP_E"]
## The stories the store can tell, like IceCreamShop.STORIES: what the comisario says once it's guessed, its "find it"
## row, what it hides in spots drawn with the seed (with their half heights and whether they're heavy), the checklist
## rows of its extras and its rig. The first hidden item is the main evidence and the rest extras.
const STORIES := {
	"fake_toys": {
		"briefing": ["BRIEF_RIGHT", "BRIEF_FAKE_TOYS_B", "BRIEF_FAKE_TOYS_C", "BRIEF_FAKE_TOYS_D"],
		"find": "OBJ_FIND_FAKE_DOLLS",
		"hidden": [preload("res://scenes/props/fake_doll_box.tscn"), preload("res://scenes/props/original_stamp.tscn"),
			preload("res://scenes/props/doll_invoice.tscn")],
		"half_heights": [0.18, 0.07, 0.01],
		"heavy": [true, false, false],
		"extra_keys": ["OBJ_EXTRA_ORIGINAL_STAMP", "OBJ_EXTRA_DOLL_INVOICE"],
		"rig": preload("res://scripts/case/toy/fake_toys_rig.gd"),
	},
}
## Where the suspicion notes can lie: on the salon's floor, by the counter, in the storeroom, the workshop and the yard.
const NOTE_PLACES: Array[Vector3] = [
	Vector3(1.2, FLOOR_TOP, 7.8), Vector3(8.6, FLOOR_TOP, 5.4), Vector3(-6.5, FLOOR_TOP, 1.0),
	Vector3(-0.5, FLOOR_TOP, -2.0), Vector3(4.5, FLOOR_TOP, -1.5), Vector3(-2.0, FLOOR_TOP, -7.0),
]
const TOP_MODEL := preload("res://assets/models/giant_top.glb")
const VAN_MODEL := preload("res://assets/models/toy_van.glb")
## The lot; the building goes from BACK_WALL_Z to FRONT_WALL_Z, the yard behind it and the sidewalk strip in front.
const HALF_X := 11.0
const HALF_Z := 10.0
const FRONT_WALL_Z := 8.5
const BACK_WALL_Z := -5.0
const FLOOR_TOP := 0.06
const WALL_TOP := GameScale.FLOOR_HEIGHT - PlaceBuilder.SLAB
const ROOF_TOP := GameScale.FLOOR_HEIGHT
const ENTRANCE_X := 0.0
## The wall between the salon (z > SALON_Z) and the rooms behind it, with the storeroom's, the workshop's and the
## bathroom's doors; the walls between those rooms, and the workshop's back door to the yard.
const SALON_Z := 0.0
const STORE_DOOR_X := -7.5
const WORKSHOP_DOOR_X := 2.5
const BATH_DOOR_X := 8.5
const STORE_X1 := -4.0
const BATH_X0 := 6.0
const BACK_DOOR_X := 0.0
## The five shelves in aisles, long side along X, toys on both faces.
const SHELVES: Array[Vector3] = [Vector3(-4.5, FLOOR_TOP, 2.2), Vector3(-1.0, FLOOR_TOP, 2.2),
	Vector3(-4.5, FLOOR_TOP, 4.8), Vector3(-1.0, FLOOR_TOP, 4.8), Vector3(2.5, FLOOR_TOP, 4.8)]
const SHELF_SIZE := Vector3(3.0, 1.8, 0.6)
## The counter (customers on its +Z side) with the till, and the train's control box next to it.
const COUNTER_AT := Vector3(6.5, FLOOR_TOP, 6.6)
const COUNTER_SIZE := Vector3(3.0, 1.0, 0.9)
const CONTROL_AT := Vector3(4.6, FLOOR_TOP, 6.6)
## The train table with its loop and the tunnel on its +X curve.
const TRAIN_AT := Vector3(6.0, FLOOR_TOP, 2.6)
const TRAIN_SIZE := Vector3(4.4, 0.9, 2.4)
## The collectors' glass case against the east wall, its glass to -X; the block castle on its table; the teddy.
const CASE_AT := Vector3(10.6, FLOOR_TOP, 4.6)
const CASE_SIZE := Vector3(2.4, 1.8, 0.6)
const CASTLE_AT := Vector3(9.6, FLOOR_TOP, 7.6)
const CASTLE_SIZE := Vector3(1.4, 0.8, 1.0)
const TEDDY_AT := Vector3(-2.2, FLOOR_TOP, 7.0)
## The ball pit in the salon's front corner: a padded rim around a floor of balls.
const PIT_AT := Vector3(-8.5, FLOOR_TOP, 6.0)
const PIT_SIZE := Vector3(4.0, 0.6, 4.0)
const PIT_FLOOR := 0.3
## The van in the yard, its front to +X.
const VAN_AT := Vector3(4.0, 0.0, -7.6)
## How fast a prop must hit to crack the glass case or knock the castle down, and their fines.
const CASE_SPEED := 3.0
const CASE_FINE := 30
const CASTLE_SPEED := 2.0
const CASTLE_FINE := 20
## Don Cucho's round, back and forth: from his workshop's bench out through its door and along the salon's middle aisle
## to the ball pit. How long he works at the bench between rounds. The way to the derailed train, past the train table,
## where it falls off the table by the tunnel, where he crouches to pick it up (facing it and the east wall, his back
## to the salon) and how long it takes him.
const CUCHO_ROUTE: Array[Vector3] = [
	Vector3(1.5, FLOOR_TOP, -2.5), Vector3(WORKSHOP_DOOR_X, FLOOR_TOP, -1.0), Vector3(WORKSHOP_DOOR_X, FLOOR_TOP, 1.0),
	Vector3(2.0, FLOOR_TOP, 3.5), Vector3(-1.0, FLOOR_TOP, 3.5), Vector3(-4.5, FLOOR_TOP, 3.5),
	Vector3(-7.5, FLOOR_TOP, 3.5),
]
const BENCH_PAUSE := 90.0
const TRAIN_PATH: Array[Vector3] = [Vector3(3.0, FLOOR_TOP, 0.8), Vector3(8.7, FLOOR_TOP, 0.8)]
const TRAIN_SPOT := Vector3(8.75, FLOOR_TOP, 2.6)
const TUNNEL_AT := Vector3(7.7, FLOOR_TOP + 0.9, 2.6)
const WRECK_AT := Vector3(9.5, FLOOR_TOP + 0.08, 2.6)
const TRAIN_TIME := 25.0
## What raises the complaint here besides the usual: each release of toys he hears, the glass case he sees cracked, and
## the lever once he knows the trick.
const HEARD := 5.0
## Doña Ramona's walk along the front aisle, between the shelves and the teddy.
const RAMONA_ROUTE: Array[Vector3] = [Vector3(-5.5, FLOOR_TOP, 5.8), Vector3(3.5, FLOOR_TOP, 5.8)]
const SAW_CASE := 10.0
const NOTICED := 10.0
## How fast the giant top on the roof spins, in turns a second.
const TOP_SPIN := 0.25

## Hiding spots: where something can wait, with its surface height, and whether a heavy item fits.
const SPOTS := [
	{"id": "in_toy_ball_pit", "at": Vector3(-8.5, FLOOR_TOP + PIT_FLOOR, 6.0), "heavy": true},
	{"id": "behind_toy_counter", "at": Vector3(7.0, FLOOR_TOP, 5.6), "heavy": true},
	{"id": "behind_toy_boxes", "at": Vector3(-8.0, FLOOR_TOP, -3.4), "heavy": true},
	{"id": "under_toy_bench", "at": Vector3(3.5, FLOOR_TOP, -4.3), "heavy": true},
	{"id": "in_toy_bathroom", "at": Vector3(8.6, FLOOR_TOP, -2.5), "heavy": true},
	{"id": "behind_toy_van", "at": Vector3(4.0, FLOOR_TOP, -9.3), "heavy": true},
	{"id": "in_train_tunnel", "at": Vector3(7.7, FLOOR_TOP + TRAIN_SIZE.y, 2.6), "heavy": false},
	{"id": "on_toy_counter", "at": Vector3(7.6, FLOOR_TOP + COUNTER_SIZE.y, 6.6), "heavy": false},
	{"id": "behind_giant_teddy", "at": Vector3(-2.2, FLOOR_TOP, 8.05), "heavy": false},
	{"id": "on_toy_shelf", "at": Vector3(-1.0, FLOOR_TOP + SHELF_SIZE.y, 2.2), "heavy": false},
	{"id": "on_collector_case", "at": Vector3(10.6, FLOOR_TOP + CASE_SIZE.y, 4.6), "heavy": false},
	{"id": "on_toy_bench", "at": Vector3(2.4, FLOOR_TOP + 0.9, -4.3), "heavy": false},
]

const OUTSIDE := Color(0.98, 0.86, 0.42)
const FLOOR := Color(0.9, 0.86, 0.78)
const RUG := Color(0.42, 0.62, 0.92)
const WALL_IN := Color(0.97, 0.94, 0.88)
const SKY := Color(0.62, 0.82, 0.96)
const CONCRETE := Color(0.62, 0.62, 0.6)
const WOOD := Color(0.6, 0.42, 0.28)
const CARDBOARD := Color(0.78, 0.62, 0.42)
const RED := Color(0.91, 0.29, 0.23)
const DARK := Color(0.16, 0.16, 0.2)
const TILE := Color(0.92, 0.92, 0.95)
const FENCE := Color(0.85, 0.82, 0.72)
const BLOCKS: Array[Color] = [Color(0.91, 0.29, 0.23), Color(0.95, 0.76, 0.19), Color(0.23, 0.54, 0.91),
	Color(0.3, 0.72, 0.4), Color(0.85, 0.4, 0.7)]

## Where the patrol car parks at the station, in this scene's space.
var station_parking: Transform3D
var city_map: CityMap
var store_door: FrontDoor
var wind_up: WindUpRig
var train: TrainControl
var cucho: FloorBoss
var complaint_bar: ProgressBar
var derailed := false
var ramona: DonaRamona
var shelves: Array[ToyShelfBody] = []
var pit: BallPitSpot
var till: Till
var case_broken := false
var castle_down := false
var broken_goods := 0
## The case flow every raid shares.
var raid: RaidCase
## Money taken off the case pay: the collectors' glass case and the block castle.
var fines: int:
	get: return raid.fines
	set(value): raid.fines = value
## The story this raid tells (a STORIES key); empty draws one with the seed, or takes --story=<id>.
@export var story_id := ""
## The evidence the case is about, the story's rig, what it hid and where, and its extras (checklist order).
var main: Evidence
var rig: ToyStoreRig
var hidden: Array[Evidence] = []
var hidden_spots: Array = []
var extras: Array[Evidence] = []
## Same seed, same store, same draw: the story and where its things go. 0 draws one.
@export var case_seed := 0
var _build: PlaceBuilder
var _top: Node3D
var _castle: Node3D
var _train_look: Node3D
var _wreck: Node3D
@onready var car: PatrolCar = $PatrolCar


func _ready() -> void:
	if case_seed == 0:
		case_seed = PlaceDraw.take_seed()
	if case_seed == 0:
		case_seed = PlaceDraw.new_seed()
	if story_id == "":
		story_id = pick_story(case_seed, OS.get_cmdline_user_args())
	raid = RaidCase.new()
	raid.case_seed = case_seed
	raid.story_id = story_id
	raid.story_briefing = PackedStringArray(STORIES[story_id].briefing)
	raid.find_key = STORIES[story_id].find
	raid.car = car
	raid.solved_label = %CaseSolved
	raid.failed_label = %CaseFailed
	raid.shift_screen = $ShiftScreen
	raid.place_facts = _place_facts
	add_child(raid)
	_build = PlaceBuilder.new($Built)
	_build_shell()
	_build_salon()
	_build_back()
	_build_yard()
	wind_up = WindUpRig.new()
	add_child(wind_up)
	wind_up.setup(self)
	_place_cucho()
	ramona = DonaRamona.new()
	ramona.route = RAMONA_ROUTE
	add_child(ramona)
	var city: Node3D = $City
	city.transform = CityLayout.anchor("toy_store")
	station_parking = city.transform * CityLayout.parking("station")
	car.global_transform = station_parking.translated_local(Vector3.UP * 0.05)
	$Cop.global_position = car.to_global(Vector3(2.5, 0.1, 0.55))
	city_map = CityMap.new()
	add_child(city_map)
	city_map.setup(city, "toy_store", car)
	raid.station_parking = station_parking
	_place_hidden()
	rig = (STORIES[story_id].rig as Script).new()
	add_child(rig)
	rig.setup(self)
	raid.main_evidence = main
	raid.owner_npc = cucho
	raid.owner_id = "cucho"
	raid.start(TIP_BRIEFING, SUSPICION_POOL, (city as City).comisario)
	_place_suspicion_clues()
	_give_clues()


## The store's own checklist facts, over the ones every raid has.
func _place_facts() -> Dictionary:
	return {
		"enter_key": "OBJ_ENTER_TOY",
		"guess_key": "OBJ_GUESS_TOY",
		"broken_key": "OBJ_BROKEN_TOY",
		"complaint_key": "OBJ_COMPLAINT_TOY",
		"door_open": true,
		"extras": range(extras.size()).map(func(i: int) -> Dictionary: return {"text": STORIES[story_id].extra_keys[i],
			"done": car.is_delivered(extras[i])}) if raid.story_known else [],
		"broken": broken_goods,
		"complaint": cucho.complaint,
	}


## The story with that id from --story=<id> among the user args, or one drawn from the seed.
static func pick_story(seed_value: int, args: PackedStringArray) -> String:
	for arg: String in args:
		if arg.begins_with("--story=") and STORIES.has(arg.trim_prefix("--story=")):
			return arg.trim_prefix("--story=")
	return STORIES.keys()[seed_value % STORIES.size()]


## The story's hidden items, each in a spot drawn with the seed (heavy ones only where they fit). What lands in the
## ball pit goes under the balls: only stirring it turns it up.
func _place_hidden() -> void:
	var story: Dictionary = STORIES[story_id]
	var spot_heavy: Array = SPOTS.map(func(spot: Dictionary) -> bool: return spot.heavy)
	hidden_spots = HidingDraw.draw(case_seed, spot_heavy, story.heavy, 1).spots
	for i in story.hidden.size():
		var item: Evidence = story.hidden[i].instantiate()
		item.position = SPOTS[hidden_spots[i]].at + Vector3.UP * (story.half_heights[i] + 0.01)
		add_child(item)
		hidden.append(item)
		if SPOTS[hidden_spots[i]].id == "in_toy_ball_pit" and pit.hidden == null:
			pit.hide_item(item)
	main = hidden[0]
	extras.assign(hidden.slice(1))


## One clue note for each suspicion, the true one too, on note places drawn with the seed.
func _place_suspicion_clues() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = case_seed * 17 + 3
	var free: Array = range(NOTE_PLACES.size())
	for id: String in raid.suspicions:
		var place: int = free.pop_at(rng.randi_range(0, free.size() - 1))
		var note: ClueNote = NOTE_SCENE.instantiate()
		note.text = tr("CLUE_SUSPECT_" + id)
		note.position = NOTE_PLACES[place] + Vector3.UP * 0.01
		note.rotation.y = place * 0.9
		note.read.connect(raid.add_clue)
		add_child(note)


## What don Cucho lets slip when asked (where the story's things are, in an order drawn from the seed), and what doña
## Ramona saw: where he put one of them away.
func _give_clues() -> void:
	var order: Array = range(hidden.size())
	if case_seed % 2 == 1:
		order.reverse()
	for item: int in order:
		cucho.slips.append(tr("CUCHO_SLIP") % tr("LOC_" + SPOTS[hidden_spots[item]].id))
	cucho.slipped.connect(raid.add_clue)
	var where := tr("LOC_" + SPOTS[hidden_spots[case_seed % hidden.size()]].id)
	ramona.clue = tr("CLUE_RAMONA") % where
	ramona.clue_speech = tr("RAMONA_CLUE_" + story_id) % where
	ramona.told.connect(raid.add_clue)


func _process(delta: float) -> void:
	_top.rotation.y = wrapf(_top.rotation.y + TAU * TOP_SPIN * delta, 0.0, TAU)
	if derailed and not train.is_jammed:
		_rerail()


## Don Cucho on his round, the train, what he notices and hears, and the complaint bar.
func _place_cucho() -> void:
	cucho = CUCHO_SCENE.instantiate()
	cucho.route = CUCHO_ROUTE
	cucho.printer_spot = TRAIN_SPOT
	cucho.printer_path = TRAIN_PATH
	cucho.printer = train
	cucho.fix_time = TRAIN_TIME
	cucho.fix_facing = WRECK_AT
	cucho.first_pause = BENCH_PAUSE
	add_child(cucho)
	cucho.start_at(0)
	store_door.broken.connect(cucho.door_broken)
	cucho.lawyer_called.connect(raid.fail.bind("CASE_FAILED_LAWYER_TOY"))
	till.opened.connect(func(at: Vector3) -> void: cucho.saw(at, FloorBoss.SAW_TILL))
	case_cracked.connect(func() -> void: cucho.saw(CASE_AT + Vector3(-0.4, 1.0, 0), SAW_CASE, "CUCHO_CASE"))
	wind_up.released.connect(func(_shelf: int, _at: Vector3) -> void: cucho.scold(HEARD, "CUCHO_HEARD"))
	train.jammed.connect(derail)
	train.noticed.connect(func() -> void: cucho.scold(NOTICED, "CUCHO_NOTICED"))
	var hud := CanvasLayer.new()
	var box := VBoxContainer.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	box.offset_top = 12
	hud.add_child(box)
	var title := Label.new()
	title.text = "HUD_COMPLAINT"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(title)
	complaint_bar = ProgressBar.new()
	complaint_bar.custom_minimum_size = Vector2(320, 18)
	complaint_bar.show_percentage = false
	complaint_bar.modulate = Color(1, 0.45, 0.35)
	box.add_child(complaint_bar)
	add_child(hud)
	cucho.complaint_changed.connect(func(value: float) -> void: complaint_bar.value = value)


## The train runs off the track on the tunnel's curve and off the table: it lies tipped over on the floor, and the
## crash sets off the toys of the shelf nearest to it.
func derail() -> void:
	if derailed:
		return
	derailed = true
	for part in _train_parts():
		part.visible = false
	_wreck = Node3D.new()
	_wreck.position = WRECK_AT
	_wreck.rotation = Vector3(0, 0.6, PI / 2)
	add_child(_wreck)
	var wreck := PlaceBuilder.new(_wreck)
	wreck.mesh_box(Vector3.ZERO, Vector3(0.34, 0.16, 0.16), RED)
	wreck.mesh_box(Vector3(-0.36, 0, 0.05), Vector3(0.28, 0.12, 0.15), BLOCKS[1])
	say(TUNNEL_AT + Vector3(0, 1.0, 0), "TOY_TRAIN_DERAILED")
	wind_up.release(nearest_shelf(TUNNEL_AT))


## The shelf whose middle is nearest to `at`.
static func nearest_shelf(at: Vector3) -> int:
	var best := 0
	for i in SHELVES.size():
		if Vector2(SHELVES[i].x - at.x, SHELVES[i].z - at.z).length() < \
				Vector2(SHELVES[best].x - at.x, SHELVES[best].z - at.z).length():
			best = i
	return best


## Back on the track.
func _rerail() -> void:
	derailed = false
	for part in _train_parts():
		part.visible = true
	_wreck.queue_free()
	_wreck = null


## The little train's pieces in the train table's model (the engine, its chimney and the cars).
func _train_parts() -> Array[Node]:
	var parts: Array[Node] = []
	for node in _train_look.find_children("*", "MeshInstance3D", true, false):
		if node.name.begins_with("engine") or node.name.begins_with("chimney") or node.name.begins_with("cars"):
			parts.append(node)
	return parts


## The floors, the outer walls with the entrance, the roof with the giant top, and the sign over the door.
func _build_shell() -> void:
	_build.slab(-HALF_X, HALF_X, BACK_WALL_Z, FRONT_WALL_Z, FLOOR_TOP, FLOOR)
	_build.slab(-HALF_X, HALF_X, FRONT_WALL_Z, HALF_Z, FLOOR_TOP, CONCRETE)
	_build.slab(-HALF_X, HALF_X, -HALF_Z, BACK_WALL_Z, FLOOR_TOP, CONCRETE)
	_build.slab(-HALF_X, HALF_X, BACK_WALL_Z, FRONT_WALL_Z, ROOF_TOP, OUTSIDE.darkened(0.25))
	# A blue rug down the middle aisle, only for the look.
	_build.mesh_box(Vector3(ENTRANCE_X + 0.75, FLOOR_TOP + 0.005, 5.5), Vector3(1.5, 0.01, 6.0), RUG)
	_build.wall_at("x", FRONT_WALL_Z, -HALF_X, HALF_X, 0.0, WALL_TOP, [ENTRANCE_X], OUTSIDE)
	_build.wall_at("x", BACK_WALL_Z, -HALF_X, HALF_X, 0.0, WALL_TOP, [BACK_DOOR_X], OUTSIDE)
	_build.wall_at("z", -HALF_X, BACK_WALL_Z, FRONT_WALL_Z, 0.0, WALL_TOP, [], OUTSIDE)
	_build.wall_at("z", HALF_X, BACK_WALL_Z, FRONT_WALL_Z, 0.0, WALL_TOP, [], OUTSIDE)
	# A red awning over the front.
	_build.mesh_box(Vector3(0, WALL_TOP - 0.2, FRONT_WALL_Z + 0.6), Vector3(HALF_X * 2, 0.08, 1.2), RED)
	for line: Array in [["PLACE_TOY_STORE", 64, 2.75], ["TOY_SLOGAN", 32, 3.2]]:
		var label := Label3D.new()
		label.text = line[0]
		label.font_size = line[1]
		label.pixel_size = 0.01
		label.outline_size = 12
		label.modulate = OUTSIDE.lightened(0.5)
		label.position = Vector3(-4.0, line[2], FRONT_WALL_Z + 0.1)
		$Built.add_child(label)
	_top = _model(TOP_MODEL, Vector3(4.0, ROOF_TOP + 0.05, 6.0))


## The salon: the five shelves, the counter with the till, the train table and its control box, the glass case, the
## castle, the teddy by the door, the ball pit, and the wall to the rooms behind.
func _build_salon() -> void:
	for at: Vector3 in SHELVES:
		_model(SHELF_MODEL, at)
		var shelf := ToyShelfBody.new()
		shelf.size = SHELF_SIZE
		shelf.position = at + Vector3(0, SHELF_SIZE.y / 2, 0)
		add_child(shelf)
		shelves.append(shelf)
	_model(COUNTER_MODEL, COUNTER_AT)
	_build.shape(_build.body(COUNTER_AT + Vector3(0, COUNTER_SIZE.y / 2, 0)), COUNTER_SIZE)
	till = Till.new()
	till.position = COUNTER_AT + Vector3(-0.9, COUNTER_SIZE.y + Till.SIZE.y / 2, 0)
	till.key_hint = "HINT_TILL_KEY_TOY"
	add_child(till)
	# The train's control box with its lever, facing the customers' side.
	train = TrainControl.new()
	train.position = CONTROL_AT
	add_child(train)
	_train_look = _model(TRAIN_MODEL, TRAIN_AT)
	_build.shape(_build.body(TRAIN_AT + Vector3(0, TRAIN_SIZE.y / 2, 0)), TRAIN_SIZE)
	_model(CASE_MODEL, CASE_AT, -PI / 2)
	var solid := _build.body(CASE_AT + Vector3(0, CASE_SIZE.y / 2, 0))
	solid.rotation.y = -PI / 2
	_build.shape(solid, CASE_SIZE)
	var glass := _area(CASE_AT + Vector3(-0.6, 1.0, 0), Vector3(0.6, 1.4, CASE_SIZE.x))
	glass.body_entered.connect(func(body: Node3D) -> void:
		if body is RigidBody3D and (body as RigidBody3D).linear_velocity.length() > CASE_SPEED:
			crack_case())
	_castle = _model(CASTLE_MODEL, CASTLE_AT)
	_build.shape(_build.body(CASTLE_AT + Vector3(0, CASTLE_SIZE.y / 2, 0)), CASTLE_SIZE)
	var blocks := _area(CASTLE_AT + Vector3(0, 1.2, 0), Vector3(1.8, 0.9, 1.4))
	blocks.body_entered.connect(func(body: Node3D) -> void:
		if body is RigidBody3D and (body as RigidBody3D).linear_velocity.length() > CASTLE_SPEED:
			knock_castle())
	_model(TEDDY_MODEL, TEDDY_AT)
	_build.shape(_build.body(TEDDY_AT + Vector3(0, 1.0, 0)), Vector3(1.3, 2.0, 1.1))
	_model(PIT_MODEL, PIT_AT)
	pit = BallPitSpot.new()
	pit.position = PIT_AT + Vector3(0, PIT_FLOOR, 0)
	add_child(pit)
	for side: float in [-1.0, 1.0]:
		_build.shape(_build.body(PIT_AT + Vector3(0, PIT_SIZE.y / 2, side * 1.9)), Vector3(PIT_SIZE.x, PIT_SIZE.y, 0.2))
		_build.shape(_build.body(PIT_AT + Vector3(side * 1.9, PIT_SIZE.y / 2, 0)), Vector3(0.2, PIT_SIZE.y, 3.6))
	_build.wall_at("x", SALON_Z, -HALF_X, HALF_X, 0.0, WALL_TOP, [STORE_DOOR_X, WORKSHOP_DOOR_X, BATH_DOOR_X], SKY)
	for at: Vector3 in [Vector3(-6.0, 2.2, 4.0), Vector3(0.0, 2.2, 4.0), Vector3(6.0, 2.2, 4.0)]:
		_build.light(at)


## The storeroom with boxes piled to the ceiling behind its locked door, don Cucho's workshop with the bench and the
## magnifier, and the bathroom.
func _build_back() -> void:
	_build.wall_at("z", STORE_X1, BACK_WALL_Z, SALON_Z, 0.0, WALL_TOP, [], WALL_IN)
	_build.wall_at("z", BATH_X0, BACK_WALL_Z, SALON_Z, 0.0, WALL_TOP, [], WALL_IN)
	for i in 12:
		var size := Vector3(0.8, 0.6, 0.7)
		var at := Vector3(-10.4 + (i % 4) * 0.85, FLOOR_TOP + 0.3 + (i / 4) * 0.62, -4.5)
		_build.box(at, size, CARDBOARD.darkened(0.08 * (i % 3)))
	_build.box(Vector3(-5.0, FLOOR_TOP + 0.3, -1.0), Vector3(0.8, 0.6, 0.7), CARDBOARD)
	store_door = DOOR_SCENE.instantiate()
	store_door.position = Vector3(STORE_DOOR_X - GameScale.DOOR_WIDTH / 2, 0.0, SALON_Z)
	add_child(store_door)
	# The workshop's bench on legs, with the magnifier and a robot opened up on it.
	var bench := Vector3(3.0, FLOOR_TOP, -4.3)
	_build.box(bench + Vector3(0, 0.875, 0), Vector3(2.2, 0.05, 0.8), WOOD)
	_build.legs(bench, Vector2(2.2, 0.8), 0.85, WOOD.darkened(0.3))
	_build.mesh_box(bench + Vector3(0.6, 0.98, 0), Vector3(0.3, 0.16, 0.2), BLOCKS[2])
	_build.mesh_box(bench + Vector3(0.95, 1.1, -0.2), Vector3(0.04, 0.4, 0.04), DARK)
	_build.mesh_box(bench + Vector3(0.95, 1.3, -0.05), Vector3(0.18, 0.18, 0.02), SKY)
	_build.box(Vector3(-2.8, FLOOR_TOP + 0.5, -4.5), Vector3(1.2, 1.0, 0.5), WOOD)
	# The bathroom.
	_build.box(Vector3(10.4, FLOOR_TOP + 0.25, -4.2), Vector3(0.5, 0.5, 0.6), TILE)
	_build.box(Vector3(6.6, FLOOR_TOP + 0.45, -1.0), Vector3(0.5, 0.9, 0.6), TILE)
	for at: Vector3 in [Vector3(-7.5, 2.2, -2.5), Vector3(1.0, 2.2, -2.5), Vector3(8.5, 2.2, -2.5)]:
		_build.light(at).light_energy = 0.5


## The fenced yard behind the workshop with the delivery van and a pile of empty boxes.
func _build_yard() -> void:
	_build.wall_at("x", -HALF_Z, -HALF_X, HALF_X, 0.0, 1.2, [], FENCE)
	for x: float in [-HALF_X, HALF_X]:
		_build.wall_at("z", x, -HALF_Z, BACK_WALL_Z, 0.0, 1.2, [], FENCE)
	_model(VAN_MODEL, VAN_AT, PI / 2)
	_build.shape(_build.body(VAN_AT + Vector3(0, 1.1, 0)), Vector3(4.6, 2.2, 2.0))
	for i in 5:
		_build.box(Vector3(-7.6 + (i % 3) * 0.7, FLOOR_TOP + 0.25 + (i / 3) * 0.5, -8.4), Vector3(0.6, 0.5, 0.6),
			CARDBOARD.lightened(0.05 * i))


## Cracks the collectors' glass case, once: a fine and a crack across it.
func crack_case() -> void:
	if case_broken:
		return
	case_broken = true
	broken_goods += 1
	fines += CASE_FINE
	raid.float_label("-%d" % CASE_FINE, to_global(CASE_AT + Vector3(-0.6, 2.4, 0)), Color(1, 0.3, 0.25))
	_build.mesh_box(CASE_AT + Vector3(-0.32, 1.2, 0.2), Vector3(0.01, 0.03, 1.6), DARK)
	_build.mesh_box(CASE_AT + Vector3(-0.32, 1.0, -0.4), Vector3(0.01, 0.4, 0.03), DARK)
	say(CASE_AT + Vector3(-0.6, 2.2, 0), "TOY_CASE_BROKEN")
	case_cracked.emit()


## Knocks the block castle down, once: its blocks lie all over the floor around the bare table, and a fine.
func knock_castle() -> void:
	if castle_down:
		return
	castle_down = true
	broken_goods += 1
	fines += CASTLE_FINE
	raid.float_label("-%d" % CASTLE_FINE, to_global(CASTLE_AT + Vector3.UP * 2.2), Color(1, 0.3, 0.25))
	_castle.visible = false
	_build.mesh_box(CASTLE_AT + Vector3(0, CASTLE_SIZE.y / 2, 0), CASTLE_SIZE, Color(0.96, 0.94, 0.89))
	var rng := RandomNumberGenerator.new()
	rng.seed = case_seed
	for i in 12:
		var spot := Vector3(rng.randf_range(-1.4, 1.2), 0.12, rng.randf_range(-1.4, 0.7))
		_build.mesh_box(CASTLE_AT + spot, Vector3(0.28, 0.24, 0.28), BLOCKS[i % BLOCKS.size()])
	say(CASTLE_AT + Vector3(0, 2.0, 0), "TOY_CASTLE_DOWN")
	castle_fallen.emit()


func _area(center: Vector3, size: Vector3) -> Area3D:
	var area := Area3D.new()
	area.position = center
	area.collision_layer = 0
	area.collision_mask = 4
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	area.add_child(shape)
	add_child(area)
	return area


## A floating line over `at` for a few seconds.
func say(at: Vector3, key: String) -> void:
	var label := Label3D.new()
	label.text = key
	label.font_size = 48
	label.pixel_size = 0.01
	label.outline_size = 12
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.position = at
	add_child(label)
	get_tree().create_timer(3.0).timeout.connect(label.queue_free)


## A model only for the look, standing at `at` and turned `turn` around Y.
func _model(scene: PackedScene, at: Vector3, turn := 0.0) -> Node3D:
	var look: Node3D = scene.instantiate()
	look.position = at
	look.rotation.y = turn
	$Built.add_child(look)
	return look
