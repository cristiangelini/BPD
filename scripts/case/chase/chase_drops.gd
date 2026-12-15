class_name ChaseDrops
extends Node

## What each suspect leaves on the street behind him (persecucion.md, "Los sospechosos"): the ice cream man drips ice
## cream every DRIP_EVERY seconds, and on a puddle the patrol car's tires lose their grip; the moving truck drops a piece
## of furniture at every corner he turns, which is in the way (a loose body: knocking it over isn't a fine, but it
## slows you down); the school bus is full of kids shouting out of the windows. The market's vegetable trike loses a
## pumpkin, a cabbage or a watermelon at every corner it turns, the same way (politico-mercado.md), and the Chef
## Flambé's delivery scooter a pizza box (infiltracion-restaurante.md), a trail to follow. The clown car honks
## all the way and drops an inflatable clown (ChaseDummy) every DUMMY_EVERY seconds. The fruit truck control's runaway
## pickup (control-frutas.md) drops MELONS_PER_CORNER watermelons at every corner it turns, rolling down the street; the
## patrol car running into one splits it. The crowded car control's runaway sedan (control-auto-lleno.md, answer 3)
## lets one of the gang jump out at every corner it turns, who runs off down the street. The ghost car control's pilot
## (control-auto-fantasma.md) has his ghost car follow him: at every corner he turns, it cuts in across the street behind
## him, in the patrol car's way (ChaseGhost). The wedding check's El Colado (control-boda.md) cuts CANS_PER_CORNER of
## his tin cans loose at every corner he turns, clattering down the street (ChaseCan). The street race's El Turbo
## (control-carrera.md) spins round at every corner he turns, to show off (SuspectCar.spin). The fog check's La Bruma
## (control-neblina.md) honks at every corner he turns, his horn's bubble seen through the fog (HornBubble). The
## circus move's El Peludo (control-circo.md) drops banana peels: the patrol car skids on them. The parade's El Antifaz
## (control-desfile.md) shoots confetti at every corner he turns: driving into it covers the windshield
## (ConfettiCloud). The bridge's cement mixer (politico-puente.md) drops a blob of cement at
## every corner it turns: driving through it the patrol car sticks and slows down to BLOB_SPEED. The museum's art van opens its back doors every FRAME_EVERY seconds and an
## empty gilt frame falls out (ChaseFrame). The hotel's shuttle loses a suitcase off its roof every SUITCASE_EVERY
## seconds (ChaseSuitcase): run over, its clothes cover the patrol car's windshield. The office's water truck loses a
## jug off its back every JUG_EVERY seconds, rolling down the street (ChaseJug): run over, it bursts and the patrol car
## skids on the water. The Monedero nephew's golden limousine throws a ball of yarn out of the window every YARN_EVERY
## seconds (ChaseYarn): run over, the patrol car goes at half its speed for a while.
## The zoo's van (escena-zoo.md) drops ZOO_PEELS_PER_CORNER banana peels at every corner it turns, like El Peludo's;
## a cop on foot who steps on one slips and falls for PEEL_FALL seconds. Every number here is (propuesta).

const DRIP_EVERY := 3.0
## A puddle's size (m), how long it lasts, and the grip left on it.
const PUDDLE_RADIUS := 2.2
const PUDDLE_SECONDS := 25.0
const PUDDLE_GRIP := 0.2
const PUDDLE_COLORS: Array[Color] = [Color(0.95, 0.45, 0.65), Color(0.35, 0.8, 0.62), Color(0.85, 0.65, 0.35),
	Color(0.88, 0.93, 0.97)]
## The last of PUDDLE_COLORS: the floor polisher's wax (politico-escuela.md), as slippery as ice cream.
const WAX := 3
## The furniture: model, collision size and weight (kg); at most this many on the street.
const FURNITURE := [
	{"model": preload("res://assets/models/falling_sofa.glb"), "size": Vector3(1.8, 0.9, 0.8), "mass": 60.0},
	{"model": preload("res://assets/models/falling_wardrobe.glb"), "size": Vector3(0.9, 1.5, 0.5), "mass": 70.0},
	{"model": preload("res://assets/models/falling_lamp.glb"), "size": Vector3(0.5, 1.6, 0.5), "mass": 8.0},
	{"model": preload("res://assets/models/falling_box.glb"), "size": Vector3(0.6, 0.5, 0.6), "mass": 12.0},
]
const MAX_FURNITURE := 12
## The vegetable trike's veggies, light and round: they roll, and a car going over them only bumps.
const VEGGIES := [
	{"model": preload("res://assets/models/market_veggie_pumpkin.glb"), "size": Vector3(0.68, 0.55, 0.65), "mass": 6.0},
	{"model": preload("res://assets/models/market_veggie_cabbage.glb"), "size": Vector3(0.48, 0.44, 0.46), "mass": 2.0},
	{"model": preload("res://assets/models/market_veggie_melon.glb"), "size": Vector3(0.55, 0.5, 0.78), "mass": 8.0},
]
## The Chef's pizza boxes, light and flat.
const PIZZAS := [{"model": preload("res://assets/models/pizza_box.glb"), "size": Vector3(0.4, 0.05, 0.4), "mass": 0.5}]
## The station's old patrol car with the station crime scene's culprit at the wheel (escena-comisaria.md) loses a piece
## at every corner it turns.
const CAR_PARTS := [
	{"model": preload("res://assets/models/car_hubcap.glb"), "size": Vector3(0.44, 0.06, 0.44), "mass": 3.0},
	{"model": preload("res://assets/models/car_bumper.glb"), "size": Vector3(1.7, 0.16, 0.3), "mass": 12.0},
	{"model": preload("res://assets/models/car_roof_siren.glb"), "size": Vector3(0.9, 0.24, 0.25), "mass": 6.0},
]
## Where it falls off: this far behind his back.
const BEHIND := 3.5
## The kids shout a line every this many seconds.
const KIDS_EVERY := 2.5
const KIDS_LINES := ["CHASE_KIDS_1", "CHASE_KIDS_2", "CHASE_KIDS_3", "CHASE_KIDS_4", "CHASE_KIDS_5"]
## What shows over the vehicle all the way: the kids' shouts, the clown car's horn.
const SHOUTS := {"school_bus": KIDS_LINES, "clown_car": ["CHASE_HONK_1", "CHASE_HONK_2", "CHASE_HONK_3"]}
const DUMMY_EVERY := 5.0
const MAX_DUMMIES := 8
const FRAME_EVERY := 5.0
const MAX_FRAMES := 8
const SUITCASE_EVERY := 5.0
const PLANETS_PER_CORNER := 2
const MAX_PLANETS := 12
## Seconds a hit planet holds the patrol car back, and how hard (the share of its speed lost per second).
const PLANET_HOLD_SECONDS := 1.0
const PLANET_DRAG := 1.5
const MAX_SUITCASES := 8
const YARN_EVERY := 5.0
const MAX_YARNS := 8
const JUG_EVERY := 5.0
const MAX_JUGS := 8
## How fast a jug rolls off the truck's back, in m/s.
const JUG_ROLL := 2.0
const BOOKS_PER_CORNER := 2
const MAX_BOOKS := 12
const ICE_PER_CORNER := 2
const MAX_ICE := 12
const ICE_GRIP := 0.15
const ICE_SKID_SECONDS := 2.0
const PARCELS_PER_CORNER := 2
const MAX_PARCELS := 12
const SCENERY_PER_CORNER := 2
const MAX_SCENERY := 12
const MELONS_PER_CORNER := 2
const MAX_MELONS := 12
## How fast they roll off the back, in m/s.
const MELON_ROLL := 5.0
## A jumper leaves the runaway packed car this fast sideways.
const JUMP_SPEED := 3.0
## The ghost car cuts in this far behind the runaway's back, starting this far to one side, never this close to the
## patrol car (it doesn't land on it).
const GHOST_BEHIND := 9.0
const GHOST_SIDE := 2.0
const GHOST_CLEAR := 7.0
const CANS_PER_CORNER := 3
## The circus move's El Peludo (control-circo.md) drops this many banana peels at every corner he turns, a little apart
## across the street; the patrol car's tires lose their grip on one (PEEL_GRIP) for PEEL_SECONDS (propuesta).
const PEELS_PER_CORNER := 3
const PEEL_SPREAD := 1.6
const PEEL_RADIUS := 0.9
const PEEL_SECONDS := 30.0
const PEEL_GRIP := 0.12
const ZOO_PEELS_PER_CORNER := 2
const PEEL_FALL := 1.5
const BANANA_PEEL := preload("res://assets/models/banana_peel.glb")
const MAX_CANS := 18
## Cut loose, a can rolls back this fast, give or take.
const CAN_ROLL := 3.0
## The cement blobs: their size (m), how long they last, the most at once, and how hard they hold the car back.
const BLOB_MODEL := preload("res://assets/models/cement_blob.glb")
const BLOB_RADIUS := 1.2
const BLOB_SECONDS := 40.0
const MAX_BLOBS := 10
const BLOB_SPEED := 15.0 / 3.6
const BLOB_DRAG := 4.0

var case: ChaseCase
## The ice cream puddles on the street: [mesh, seconds left].
var puddles: Array[Array] = []
var furniture: Array[RigidBody3D] = []
var dummies: Array[ChaseDummy] = []
var frames: Array[ChaseFrame] = []
var suitcases: Array[ChaseSuitcase] = []
var books: Array[ChaseBooks] = []
var ice: Array[ChaseIce] = []
## Seconds the patrol car still skids after running over a block of ice.
var ice_skid_left := 0.0
var planets: Array[ChasePlanet] = []
## Seconds the patrol car is still held back by a planet it hit.
var planet_hold_left := 0.0
## Seconds the patrol car's windshield stays covered in a run-over suitcase's clothes.
var laundry_left := 0.0
var yarns: Array[ChaseYarn] = []
## Seconds the patrol car's wheels stay tangled in wool, and the speed (m/s) it can't go over meanwhile.
var tangle_left := 0.0
var tangle_speed := 0.0
var jugs: Array[ChaseJug] = []
## Seconds the patrol car's tires stay wet from a burst jug, skidding as on a puddle.
var soaked_left := 0.0
var parcels: Array[ChaseParcel] = []
## Seconds the patrol car's windshield stays covered in a broken parcel's envelopes.
var envelopes_left := 0.0
var scenery: Array[ChaseScenery] = []
## Seconds the patrol car's windshield stays covered by a cardboard flat on its hood.
var scenery_left := 0.0
var melons: Array[Watermelon] = []
## The cement blobs on the street: [node, seconds left].
var blobs: Array[Array] = []
## The gang still in the runaway packed car besides its driver: one jumps out at each corner.
var riders_left := 0
var jumpers: Array[CrowdRider] = []
## The ghost car's paint (TrafficCar.MODELS) when the runaway is its pilot; -1 otherwise.
var ghost_look := -1
var ghost: ChaseGhost
## The runaway is the wedding's El Colado: his cans clatter off at the corners.
var wedding := false
var cans: Array[ChaseCan] = []
## The runaway is the circus move's El Peludo: banana peels at the corners, [model, seconds left] each.
var bananas := false
var peels: Array[Array] = []
## The runaway is the parade's El Antifaz: a confetti cloud at the corners, and the seconds the patrol car's
## windshield stays covered.
var confetti := false
var clouds: Array[ConfettiCloud] = []
var blind_left := 0.0
## The runaway is the street race's El Turbo: he spins at the corners.
var race := false
## The runaway is the fog check's La Bruma: his horn (FogCar.horn_text), -1 otherwise; its bubble over his car.
var fog_horn := -1
var horn_bubble: HornBubble
## How many times he honked (online, the guests honk as many).
var honks := 0
var _drip_left := DRIP_EVERY
var _dummy_left := DUMMY_EVERY
var _frame_left := FRAME_EVERY
var _suitcase_left := SUITCASE_EVERY
var _yarn_left := YARN_EVERY
var _jug_left := JUG_EVERY
var _kids_left := 0.0
var _kids_line := 0
var kids_bubble: Label3D
var _rng := RandomNumberGenerator.new()
## The grip the weather leaves the patrol car's tires (ChaseWeather, the rain).
var weather_grip := 1.0
var _dropped := 0


func _ready() -> void:
	_rng.seed = hash("drops %d" % case.case_seed)
	case.truck.corner_passed.connect(_on_corner)
	if SHOUTS.has(case.suspect_id):
		kids_bubble = Label3D.new()
		kids_bubble.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		kids_bubble.pixel_size = 0.006
		kids_bubble.outline_size = 12
		kids_bubble.font_size = 44
		kids_bubble.modulate = Color(1, 0.95, 0.6)
		kids_bubble.position.y = 3.6 if case.suspect_id == "school_bus" else 2.4
		kids_bubble.hide()
		case.truck.add_child(kids_bubble)


func _physics_process(delta: float) -> void:
	# Online the host drops them and tells the guests (a guest's furniture is the host's, copied by NpcSync).
	if case.suspect_id in ["ice_cream", SuspectCar.FLOOR_POLISHER] and case.chasing and not case.stopped and not case.follower:
		_drip_left -= delta
		if _drip_left <= 0.0:
			_drip_left = DRIP_EVERY
			drip()
	if case.suspect_id == "clown_car" and case.chasing and not case.stopped and not case.follower:
		_dummy_left -= delta
		if _dummy_left <= 0.0:
			_dummy_left = DUMMY_EVERY
			drop_dummy()
	if case.suspect_id == SuspectCar.ART_VAN and case.chasing and not case.stopped and not case.follower:
		_frame_left -= delta
		if _frame_left <= 0.0:
			_frame_left = FRAME_EVERY
			drop_frame()
	if case.suspect_id == SuspectCar.HOTEL_SHUTTLE:
		if case.chasing and not case.stopped and not case.follower:
			_suitcase_left -= delta
			if _suitcase_left <= 0.0:
				_suitcase_left = SUITCASE_EVERY
				drop_suitcase()
		laundry_left = maxf(laundry_left - delta, 0.0)
		ConfettiCloud.cover(case.car, laundry_left > 0.0)
	if case.suspect_id == SuspectCar.LIMO:
		if case.chasing and not case.stopped and not case.follower:
			_yarn_left -= delta
			if _yarn_left <= 0.0:
				_yarn_left = YARN_EVERY
				drop_yarn()
		_hold_tangled(delta)
	if case.suspect_id == SuspectCar.WATER_TRUCK and case.chasing and not case.stopped and not case.follower:
		_jug_left -= delta
		if _jug_left <= 0.0:
			_jug_left = JUG_EVERY
			drop_jug()
	soaked_left = maxf(soaked_left - delta, 0.0)
	if case.suspect_id == SuspectCar.MAIL_VAN:
		envelopes_left = maxf(envelopes_left - delta, 0.0)
		ConfettiCloud.cover(case.car, envelopes_left > 0.0)
	if case.suspect_id == SuspectCar.SCENERY_TRUCK:
		scenery_left = maxf(scenery_left - delta, 0.0)
		ConfettiCloud.cover(case.car, scenery_left > 0.0)
	if kids_bubble and case.chasing and not case.stopped:
		_kids_left -= delta
		if _kids_left <= 0.0:
			_kids_left = KIDS_EVERY
			var lines: Array = SHOUTS[case.suspect_id]
			kids_bubble.text = lines[_kids_line % lines.size()]
			kids_bubble.show()
			_kids_line += 1
	elif kids_bubble:
		kids_bubble.hide()
	for puddle in puddles.duplicate():
		puddle[1] -= delta
		if puddle[1] <= 0.0:
			(puddle[0] as Node).queue_free()
			puddles.erase(puddle)
	for peel in peels.duplicate():
		peel[1] -= delta
		if peel[1] <= 0.0:
			(peel[0] as Node).queue_free()
			peels.erase(peel)
	if case.suspect_id == SuspectCar.ZOO_VAN and not case.follower:
		_slip_on_peels()
	var at := case.car.global_position
	if confetti:
		_blind(at, delta)
	ice_skid_left = maxf(ice_skid_left - delta, 0.0)
	case.car.grip = weather_grip * (ICE_GRIP if ice_skid_left > 0.0 else PEEL_GRIP if on_peel(at)
		else PUDDLE_GRIP if on_puddle(at) or soaked_left > 0.0 else 1.0)
	for blob in blobs.duplicate():
		blob[1] -= delta
		if blob[1] <= 0.0:
			(blob[0] as Node).queue_free()
			blobs.erase(blob)
	if on_blob(case.car.global_position) and case.car.linear_velocity.length() > BLOB_SPEED:
		case.car.linear_velocity *= maxf(1.0 - BLOB_DRAG * delta, 0.0)
	if planet_hold_left > 0.0:
		planet_hold_left -= delta
		case.car.linear_velocity *= maxf(1.0 - PLANET_DRAG * delta, 0.0)


## Whether `at` is on a cement blob.
func on_blob(at: Vector3) -> bool:
	for blob in blobs:
		var center: Vector3 = (blob[0] as Node3D).global_position
		if Vector2(at.x - center.x, at.z - center.z).length() < BLOB_RADIUS + 0.8:
			return true
	return false


## A blob of cement off the mixer's chute, on the street behind him.
func drop_blob() -> Node3D:
	var at := _behind()
	at.y = 0.02
	if case.online and not case.follower:
		case.online.tell_chase("shown_blob", [at])
	return blob_at(at)


## A cement blob at `at` (on a guest, the host's).
func blob_at(at: Vector3) -> Node3D:
	if blobs.size() >= MAX_BLOBS:
		(blobs.pop_front()[0] as Node).queue_free()
	var blob: Node3D = BLOB_MODEL.instantiate()
	_dropped += 1
	blob.name = "Blob%d" % _dropped
	case.get_parent().add_child(blob)
	blob.global_position = at
	blob.rotation.y = _rng.randf() * TAU
	blobs.append([blob, BLOB_SECONDS])
	return blob


## Whether `at` is on an ice cream puddle.
func on_puddle(at: Vector3) -> bool:
	for puddle in puddles:
		var center: Vector3 = (puddle[0] as Node3D).global_position
		if Vector2(at.x - center.x, at.z - center.z).length() < PUDDLE_RADIUS:
			return true
	return false


## The zoo van's peels: a cop on foot who steps on one slips and falls (they drop what they hold).
func _slip_on_peels() -> void:
	for node in get_tree().get_nodes_in_group("cops"):
		var cop := node as Cop
		if cop.vehicle or cop.is_staggered() or not on_peel(cop.global_position):
			continue
		cop.get_node("Grabber").release()
		cop.knock_back(-cop.global_basis.z * 3.0, PEEL_FALL)
		cop.show_hint("HINT_ZOO_PEEL")


## Whether `at` is on a banana peel.
func on_peel(at: Vector3) -> bool:
	for peel in peels:
		var center: Vector3 = (peel[0] as Node3D).global_position
		if Vector2(at.x - center.x, at.z - center.z).length() < PEEL_RADIUS:
			return true
	return false


## The `i`th banana peel of a corner on the street behind him, across it from the others.
func drop_peel(i := 0) -> Node3D:
	var at := _behind() + case.truck.global_basis.x * PEEL_SPREAD * (i - (PEELS_PER_CORNER - 1) / 2.0)
	at.y = 0.02
	if case.online and not case.follower:
		case.online.tell_chase("shown_peel", [at])
	return peel_at(at)


## A banana peel at `at` (on a guest, the host's).
func peel_at(at: Vector3) -> Node3D:
	var peel: Node3D = BANANA_PEEL.instantiate()
	peel.name = "BananaPeel"
	case.get_parent().add_child(peel, true)
	peel.global_position = at
	peel.rotation.y = _rng.randf() * TAU
	peels.append([peel, PEEL_SECONDS])
	return peel


## A puddle of melted ice cream on the street behind him.
func drip() -> MeshInstance3D:
	var at := _behind()
	at.y = 0.02
	var color := WAX if case.suspect_id == SuspectCar.FLOOR_POLISHER else _rng.randi() % WAX
	if case.online and not case.follower:
		case.online.tell_chase("shown_puddle", [color, at])
	return puddle_at(color, at)


## A puddle of ice cream of PUDDLE_COLORS[`color`] at `at` (on a guest, the host's).
func puddle_at(color: int, at: Vector3) -> MeshInstance3D:
	var disc := CylinderMesh.new()
	disc.top_radius = PUDDLE_RADIUS
	disc.bottom_radius = PUDDLE_RADIUS
	disc.height = 0.02
	disc.radial_segments = 10
	var puddle := CopTool.piece(disc, PUDDLE_COLORS[color])
	case.get_parent().add_child(puddle)
	puddle.global_position = at
	puddles.append([puddle, PUDDLE_SECONDS])
	return puddle


func _on_corner(turned: bool) -> void:
	if not turned or not case.chasing or case.stopped or case.follower:
		return
	if case.suspect_id == "moving_truck":
		drop_furniture()
	elif case.suspect_id == SuspectCar.FRUIT_TRUCK:
		for i in MELONS_PER_CORNER:
			drop_melon()
	elif case.suspect_id == SuspectCar.VEGGIE_TRIKE:
		drop_furniture(true)
	elif case.suspect_id == SuspectCar.PIZZA_SCOOTER:
		drop_furniture(false, true)
	elif case.suspect_id == SuspectCar.CEMENT_MIXER:
		drop_blob()
	elif case.suspect_id == SuspectCar.OLD_PATROL and case.who == "staff":
		drop_furniture(false, false, true)
	elif case.suspect_id == SuspectCar.BOOKMOBILE:
		for i in BOOKS_PER_CORNER:
			drop_books()
	elif case.suspect_id == SuspectCar.FISH_TRUCK:
		for i in ICE_PER_CORNER:
			drop_ice()
	elif case.suspect_id == SuspectCar.PLANETARIUM_VAN:
		for i in PLANETS_PER_CORNER:
			drop_planet()
	elif case.suspect_id == SuspectCar.MAIL_VAN:
		for i in PARCELS_PER_CORNER:
			drop_parcel()
	elif case.suspect_id == SuspectCar.SCENERY_TRUCK:
		for i in SCENERY_PER_CORNER:
			drop_scenery()
	if riders_left > 0:
		drop_jumper()
	if ghost_look >= 0:
		cut_in()
	if wedding:
		for i in CANS_PER_CORNER:
			drop_can()
	if race:
		case.truck.spin()
	if fog_horn >= 0:
		honk()
	if bananas:
		for i in PEELS_PER_CORNER:
			drop_peel(i)
	elif case.suspect_id == SuspectCar.ZOO_VAN:
		for i in ZOO_PEELS_PER_CORNER:
			drop_peel(i)
	if confetti:
		shoot_confetti()


## El Antifaz's confetti cannon: a cloud over the street behind him.
func shoot_confetti() -> ConfettiCloud:
	var at := _behind()
	at.y = 0.0
	if case.online and not case.follower:
		case.online.tell_chase("shown_confetti", [at])
	return confetti_at(at)


## A confetti cloud at `at` (on a guest, the host's).
func confetti_at(at: Vector3) -> ConfettiCloud:
	_dropped += 1
	var cloud := ConfettiCloud.at_corner(case.get_parent(), at, hash(["confetti", case.case_seed, _dropped]))
	clouds.append(cloud)
	return cloud


## The patrol car at `at` in a confetti cloud: its windshield's covered for BLIND_SECONDS from then on.
func _blind(at: Vector3, delta: float) -> void:
	for cloud in clouds.duplicate():
		if not is_instance_valid(cloud) or cloud.left <= 0.0:
			if is_instance_valid(cloud):
				cloud.queue_free()
			clouds.erase(cloud)
		elif cloud.covers(at):
			blind_left = ConfettiCloud.BLIND_SECONDS
	blind_left = maxf(blind_left - delta, 0.0)
	ConfettiCloud.cover(case.car, blind_left > 0.0)


## La Bruma can't help it: he honks, and his horn's bubble shows over his car through the fog.
func honk() -> HornBubble:
	if not horn_bubble:
		horn_bubble = HornBubble.new()
		horn_bubble.name = "HornBubble"
		horn_bubble.position = Vector3(0, FogCar.HORN_UP, 0)
		case.truck.add_child(horn_bubble)
	horn_bubble.say(tr(FogCar.horn_text(fog_horn)))
	honks += 1
	return horn_bubble


## One of El Colado's tin cans comes loose and clatters down the street behind him.
func drop_can() -> ChaseCan:
	cans = cans.filter(func(can: ChaseCan) -> bool: return is_instance_valid(can))
	if cans.size() >= MAX_CANS:
		cans.pop_front().queue_free()
	var can := ChaseCan.new()
	_dropped += 1
	can.name = "Can%d" % _dropped
	case.get_parent().add_child(can)
	var side := case.truck.global_basis.x * _rng.randf_range(-0.8, 0.8)
	can.global_position = _behind() + side + Vector3.UP * 0.3
	can.rotation.y = _rng.randf() * TAU
	can.linear_velocity = case.truck.velocity * 0.5 - case.truck.global_basis.z * CAN_ROLL + side
	can.angular_velocity = Vector3(_rng.randf_range(-8, 8), _rng.randf_range(-8, 8), _rng.randf_range(-8, 8))
	cans.append(can)
	return can


## A piece of furniture falls off the back of the moving truck, a veggie off the trike, a pizza off the scooter or a
## piece off the station's old patrol car.
func drop_furniture(veggie := false, pizza := false, car_part := false) -> RigidBody3D:
	if furniture.size() >= MAX_FURNITURE:
		furniture.pop_front().queue_free()
	var body := ChaseFurniture.new()
	body.veggie = veggie
	body.pizza = pizza
	body.car_part = car_part
	body.piece = _rng.randi() % ChaseFurniture.pieces(veggie, pizza, car_part).size()
	_dropped += 1
	body.name = "Furniture%d" % _dropped
	case.get_parent().add_child(body)
	body.global_position = _behind() + Vector3.UP * 0.6
	body.rotation.y = _rng.randf() * TAU
	furniture.append(body)
	return body


## A watermelon rolls off the back of the runaway fruit truck: the wanted one's, so splitting it is no complaint.
func drop_melon() -> Watermelon:
	melons = melons.filter(func(melon: Watermelon) -> bool: return is_instance_valid(melon))
	if melons.size() >= MAX_MELONS:
		melons.pop_front().queue_free()
	var melon := Watermelon.new()
	melon.from_wanted = true
	_dropped += 1
	melon.name = "Melon%d" % _dropped
	case.get_parent().add_child(melon)
	var back := -case.truck.global_basis.z
	var side := case.truck.global_basis.x * _rng.randf_range(-0.6, 0.6)
	melon.global_position = _behind() + side + Vector3.UP * 0.25
	melon.rotation.y = case.truck.global_rotation.y + PI / 2
	melon.linear_velocity = case.truck.velocity + (back + side * 0.5) * MELON_ROLL
	melon.angular_velocity = case.truck.global_basis.x * -MELON_ROLL / Watermelon.RADIUS
	melons.append(melon)
	return melon


## One of the gang jumps out of the runaway packed car and runs off; there's one face less on its windows.
func drop_jumper() -> CrowdRider:
	riders_left -= 1
	var jumper := CrowdRider.new()
	_dropped += 1
	jumper.name = "Jumper%d" % _dropped
	jumper.traits = CrowdRider.look_of("chase %d" % case.case_seed, _dropped)
	var side := case.truck.global_basis.x * (1.0 if _rng.randf() < 0.5 else -1.0)
	jumper.runaway = (side - case.truck.global_basis.z).normalized()
	case.get_parent().add_child(jumper)
	jumper.global_position = case.truck.global_position + side * 1.4 + Vector3.UP * 0.4
	jumper.linear_velocity = case.truck.velocity * 0.5 + side * JUMP_SPEED + Vector3.UP * 2.0
	jumper.say(tr("CROWD_JUMP_LINE_%d" % (_dropped % CrowdRider.JUMP_LINES)))
	jumpers.append(jumper)
	CrowdedCar.show_inside(case.truck, riders_left + 1)
	return jumper


## The ghost car cuts in across the street behind its pilot, from one side or the other, unless the patrol car is
## right there.
func cut_in() -> ChaseGhost:
	var truck := case.truck
	var side := truck.global_basis.x * (1.0 if _rng.randf() < 0.5 else -1.0)
	var at := truck.global_position - truck.global_basis.z * GHOST_BEHIND + side * GHOST_SIDE
	at.y = truck.global_position.y
	if is_instance_valid(case.car) and (case.car.global_position * Vector3(1, 0, 1)).distance_to(at * Vector3(1, 0, 1)) \
			< GHOST_CLEAR:
		return null
	if not is_instance_valid(ghost):
		ghost = ChaseGhost.new()
		ghost.name = "ChaseGhost"
		ghost.look = ghost_look
		case.get_parent().add_child(ghost)
	_dropped += 1
	ghost.cut_in(Transform3D(Basis.looking_at(-side, Vector3.UP, true), at),
		tr("GHOST_HONK_%d" % (_dropped % GhostPilot.HONKS)))
	return ghost


## An inflatable clown, just like him, drops out of the back of the clown car.
func drop_dummy() -> ChaseDummy:
	dummies = dummies.filter(func(dummy: ChaseDummy) -> bool: return is_instance_valid(dummy))
	if dummies.size() >= MAX_DUMMIES:
		dummies.pop_front().queue_free()
	var dummy := ChaseDummy.new()
	_dropped += 1
	dummy.name = "Dummy%d" % _dropped
	case.get_parent().add_child(dummy)
	dummy.global_position = _behind() + Vector3.UP * 0.2
	dummy.rotation.y = case.truck.global_rotation.y + PI
	dummies.append(dummy)
	return dummy


## The art van's back doors swing open and an empty frame falls out, flat on the street.
func drop_frame() -> ChaseFrame:
	frames = frames.filter(func(frame: ChaseFrame) -> bool: return is_instance_valid(frame))
	if frames.size() >= MAX_FRAMES:
		frames.pop_front().queue_free()
	var frame := ChaseFrame.new()
	frame.car = case.car
	_dropped += 1
	frame.name = "Frame%d" % _dropped
	case.get_parent().add_child(frame)
	frame.global_position = _behind() + Vector3.UP * 0.1
	frame.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.4, 0.4)
	frames.append(frame)
	return frame


## A suitcase comes loose off the shuttle's roof and lands burst open on the street.
func drop_suitcase() -> ChaseSuitcase:
	suitcases = suitcases.filter(func(suitcase: ChaseSuitcase) -> bool: return is_instance_valid(suitcase))
	if suitcases.size() >= MAX_SUITCASES:
		suitcases.pop_front().queue_free()
	var suitcase := ChaseSuitcase.new()
	suitcase.car = case.car
	suitcase.drops = self
	_dropped += 1
	suitcase.name = "Suitcase%d" % _dropped
	case.get_parent().add_child(suitcase)
	suitcase.global_position = _behind() + Vector3.UP * 0.3
	suitcase.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.6, 0.6)
	suitcases.append(suitcase)
	return suitcase


## A ball of yarn flies out of the limousine's window and rolls back down the street.
func drop_yarn() -> ChaseYarn:
	yarns = yarns.filter(func(yarn: ChaseYarn) -> bool: return is_instance_valid(yarn))
	if yarns.size() >= MAX_YARNS:
		yarns.pop_front().queue_free()
	var yarn := ChaseYarn.new()
	yarn.car = case.car
	yarn.drops = self
	_dropped += 1
	yarn.name = "Yarn%d" % _dropped
	case.get_parent().add_child(yarn)
	var side := case.truck.global_basis.x * (1.2 if _rng.randf() < 0.5 else -1.2)
	yarn.global_position = _behind() + side + Vector3.UP * 0.3
	yarn.linear_velocity = -case.truck.global_basis.z * ChaseYarn.ROLL
	yarns.append(yarn)
	return yarn


## The patrol car ran over a ball of yarn going `speed` m/s: half of it for ChaseYarn.TANGLE_SECONDS.
func tangle(speed: float) -> void:
	tangle_left = ChaseYarn.TANGLE_SECONDS
	tangle_speed = speed / 2.0


## While tangled, the patrol car can't go over tangle_speed.
func _hold_tangled(delta: float) -> void:
	if tangle_left <= 0.0:
		return
	tangle_left = maxf(tangle_left - delta, 0.0)
	var car := case.car
	var flat := Vector3(car.linear_velocity.x, 0, car.linear_velocity.z)
	if flat.length() > tangle_speed:
		var held := flat.normalized() * tangle_speed
		car.linear_velocity = Vector3(held.x, car.linear_velocity.y, held.z)


## A water jug comes untied off the truck's back and rolls down the street behind it.
func drop_jug() -> ChaseJug:
	jugs = jugs.filter(func(jug: ChaseJug) -> bool: return is_instance_valid(jug))
	if jugs.size() >= MAX_JUGS:
		jugs.pop_front().queue_free()
	var jug := ChaseJug.new()
	jug.car = case.car
	jug.drops = self
	_dropped += 1
	jug.name = "Jug%d" % _dropped
	case.get_parent().add_child(jug)
	jug.global_position = _behind() + Vector3.UP * 0.4
	jug.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.3, 0.3)
	jug.linear_velocity = -case.truck.global_basis.z * JUG_ROLL
	jugs.append(jug)
	return jug


## A pile of books slides out of the bookmobile's back door onto the street, a little to one side.
func drop_books() -> ChaseBooks:
	books = books.filter(func(pile: ChaseBooks) -> bool: return is_instance_valid(pile))
	if books.size() >= MAX_BOOKS:
		books.pop_front().queue_free()
	var pile := ChaseBooks.new()
	pile.car = case.car
	_dropped += 1
	pile.name = "Books%d" % _dropped
	case.get_parent().add_child(pile)
	var side := case.truck.global_basis.x * _rng.randf_range(-1.0, 1.0)
	pile.global_position = _behind() + side + Vector3.UP * 0.2
	pile.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.8, 0.8)
	books.append(pile)
	return pile


## A block of ice slides out of the fish truck's back door onto the street, a little to one side.
func drop_ice() -> ChaseIce:
	ice = ice.filter(func(block: ChaseIce) -> bool: return is_instance_valid(block))
	if ice.size() >= MAX_ICE:
		ice.pop_front().queue_free()
	var block := ChaseIce.new()
	block.car = case.car
	block.drops = self
	_dropped += 1
	block.name = "Ice%d" % _dropped
	case.get_parent().add_child(block)
	var side := case.truck.global_basis.x * _rng.randf_range(-1.0, 1.0)
	block.global_position = _behind() + side + Vector3.UP * 0.2
	block.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.8, 0.8)
	ice.append(block)
	return block


## The patrol car ran over a block of ice: it skids for ICE_SKID_SECONDS.
func ice_hit() -> void:
	ice_skid_left = ICE_SKID_SECONDS


## An inflatable planet bounces out of the van's back doors onto the street, a little to one side.
func drop_planet() -> ChasePlanet:
	planets = planets.filter(func(planet: ChasePlanet) -> bool: return is_instance_valid(planet))
	if planets.size() >= MAX_PLANETS:
		planets.pop_front().queue_free()
	var planet := ChasePlanet.new()
	planet.car = case.car
	planet.drops = self
	planet.planet = GuideTraits.PLANETS[_rng.randi_range(0, GuideTraits.PLANETS.size() - 1)]
	_dropped += 1
	planet.name = "Planet%d" % _dropped
	case.get_parent().add_child(planet)
	var side := case.truck.global_basis.x * _rng.randf_range(-1.0, 1.0)
	planet.global_position = _behind() + side + Vector3.UP * 0.3
	planets.append(planet)
	return planet


## The patrol car hit an inflatable planet: it's held back for PLANET_HOLD_SECONDS.
func planet_hit() -> void:
	planet_hold_left = PLANET_HOLD_SECONDS


## A "Frágil" parcel falls out of the mail van's back doors onto the street, a little to one side.
func drop_parcel() -> ChaseParcel:
	# Untyped: a parcel the patrol car broke is already freed.
	parcels.assign(parcels.filter(func(parcel: Variant) -> bool: return is_instance_valid(parcel)))
	if parcels.size() >= MAX_PARCELS:
		parcels.pop_front().queue_free()
	var parcel := ChaseParcel.new()
	parcel.car = case.car
	parcel.drops = self
	_dropped += 1
	parcel.name = "Parcel%d" % _dropped
	case.get_parent().add_child(parcel)
	var side := case.truck.global_basis.x * _rng.randf_range(-1.0, 1.0)
	parcel.global_position = _behind() + side + Vector3.UP * 0.3
	parcel.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.6, 0.6)
	parcels.append(parcel)
	return parcel


## A cardboard flat (a tree or a cloud, in turn) falls off the scenery truck's flatbed onto the street, a little to one
## side, standing.
func drop_scenery() -> ChaseScenery:
	# Untyped: a flat that stuck on the patrol car is already freed.
	scenery.assign(scenery.filter(func(flat: Variant) -> bool: return is_instance_valid(flat)))
	if scenery.size() >= MAX_SCENERY:
		scenery.pop_front().queue_free()
	var flat := ChaseScenery.new()
	flat.car = case.car
	flat.drops = self
	_dropped += 1
	flat.look = "tree" if _dropped % 2 == 1 else "cloud"
	flat.name = "Scenery%d" % _dropped
	case.get_parent().add_child(flat)
	var side := case.truck.global_basis.x * _rng.randf_range(-1.0, 1.0)
	flat.global_position = _behind() + side + Vector3.UP * 0.1
	flat.rotation.y = case.truck.global_rotation.y + _rng.randf_range(-0.4, 0.4)
	scenery.append(flat)
	return flat


func _behind() -> Vector3:
	var truck := case.truck
	return truck.global_position - truck.global_basis.z * BEHIND
