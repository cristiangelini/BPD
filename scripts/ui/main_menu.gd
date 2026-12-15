class_name MainMenu
extends Control

## Placeholder main menu. Every visible text goes through tr() keys in translations/texts.csv.

const CITY_SCENE := "res://scenes/levels/city.tscn"
const BAKERY_SCENE := "res://scenes/levels/bakery.tscn"
const PIZZA_RAID_SCENE := "res://scenes/levels/pizza_raid.tscn"
const GROOMER_SCENE := "res://scenes/levels/groomer.tscn"
const APARTMENTS_SCENE := "res://scenes/levels/apartment_tower.tscn"
const WRONG_HOUSE_SCENE := "res://scenes/levels/wrong_house.tscn"
const HARDWARE_SCENE := "res://scenes/levels/hardware_store.tscn"
const FACTORY_SCENE := "res://scenes/levels/doll_factory.tscn"
const INSURANCE_SCENE := "res://scenes/levels/insurance_office.tscn"
const CAKE_LAB_SCENE := "res://scenes/levels/cake_lab.tscn"
const HOTEL_RAID_SCENE := "res://scenes/levels/hotel_raid.tscn"
const GYM_RAID_SCENE := "res://scenes/levels/gym_raid.tscn"
const GARAGE_SCENE := "res://scenes/levels/garage.tscn"
const FAIR_SCENE := "res://scenes/levels/fair.tscn"
const BIRTHDAY_RAID_SCENE := "res://scenes/levels/birthday_raid.tscn"
const CINEMA_SCENE := "res://scenes/levels/cinema.tscn"
const SUPERMARKET_SCENE := "res://scenes/levels/supermarket.tscn"
const FARM_RAID_SCENE := "res://scenes/levels/farm_raid.tscn"
const RADIO_SCENE := "res://scenes/levels/radio_station.tscn"
const BOWLING_SCENE := "res://scenes/levels/bowling.tscn"
const RINK_SCENE := "res://scenes/levels/rink.tscn"
const ICE_CREAM_SCENE := "res://scenes/levels/ice_cream_shop.tscn"
const KARAOKE_SCENE := "res://scenes/levels/karaoke.tscn"
const CAR_WASH_SCENE := "res://scenes/levels/car_wash.tscn"
const DENTIST_RAID_SCENE := "res://scenes/levels/dentist_raid.tscn"
const COSTUME_SHOP_SCENE := "res://scenes/levels/costume_shop.tscn"
const FURNITURE_SCENE := "res://scenes/levels/furniture_store.tscn"
const NURSERY_SCENE := "res://scenes/levels/nursery.tscn"
const TOY_STORE_SCENE := "res://scenes/levels/toy_store.tscn"
const PRINT_SHOP_SCENE := "res://scenes/levels/print_shop.tscn"
const PAWN_SHOP_SCENE := "res://scenes/levels/pawn_shop.tscn"
const TEST_ROOM_SCENE := "res://scenes/levels/grey_room.tscn"
const LOBBY_SCENE := "res://scenes/ui/lobby.tscn"

@onready var _play_button: Button = %PlayButton
@onready var _online_button: Button = %OnlineButton
@onready var _city_button: Button = %CityButton
@onready var _bakery_button: Button = %BakeryButton
@onready var _groomer_button: Button = %GroomerButton
@onready var _hotel_raid_button: Button = %HotelRaidButton
@onready var _test_room_button: Button = %TestRoomButton
@onready var _quit_button: Button = %QuitButton


func _ready() -> void:
	# Back at the menu, any room is over: Play is solo, and "Jugar con amigos" opens a fresh room. Play starts a new
	# campaign and Continue picks up the saved one (guardado.md); the test buttons play without one.
	Net.leave()
	Campaign.current = null
	%ContinueButton.visible = Campaign.can_continue()
	%ContinueButton.pressed.connect(_on_continue_pressed)
	# Play draws the case: the grandpa's house, the bakery, the pet salon or the hotel (PlaceDraw). Their buttons stay
	# as shortcuts.
	_play_button.pressed.connect(_on_play_pressed)
	_online_button.pressed.connect(_open_lobby)
	_city_button.pressed.connect(func() -> void: get_tree().change_scene_to_file(CITY_SCENE))
	_bakery_button.pressed.connect(func() -> void: get_tree().change_scene_to_file(BAKERY_SCENE))
	_groomer_button.pressed.connect(func() -> void: get_tree().change_scene_to_file(GROOMER_SCENE))
	%ApartmentsButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(APARTMENTS_SCENE))
	%WrongHouseButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(WRONG_HOUSE_SCENE))
	%HardwareButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(HARDWARE_SCENE))
	%FactoryButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(FACTORY_SCENE))
	%InsuranceButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(INSURANCE_SCENE))
	%PizzaRaidButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(PIZZA_RAID_SCENE))
	%CakeLabButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(CAKE_LAB_SCENE))
	_hotel_raid_button.pressed.connect(func() -> void: get_tree().change_scene_to_file(HOTEL_RAID_SCENE))
	%GymRaidButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(GYM_RAID_SCENE))
	%GarageButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(GARAGE_SCENE))
	%FairButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(FAIR_SCENE))
	%BirthdayRaidButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(BIRTHDAY_RAID_SCENE))
	%CinemaButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(CINEMA_SCENE))
	%SupermarketButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(SUPERMARKET_SCENE))
	%FarmRaidButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(FARM_RAID_SCENE))
	%RadioButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(RADIO_SCENE))
	%BowlingButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(BOWLING_SCENE))
	%RinkButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(RINK_SCENE))
	%IceCreamButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(ICE_CREAM_SCENE))
	%KaraokeButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(KARAOKE_SCENE))
	%CarWashButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(CAR_WASH_SCENE))
	%DentistRaidButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(DENTIST_RAID_SCENE))
	%CostumeShopButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(COSTUME_SHOP_SCENE))
	%FurnitureButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(FURNITURE_SCENE))
	%NurseryButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(NURSERY_SCENE))
	%ToyStoreButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(TOY_STORE_SCENE))
	%PrintShopButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(PRINT_SHOP_SCENE))
	%PawnShopButton.pressed.connect(func() -> void: get_tree().change_scene_to_file(PAWN_SHOP_SCENE))
	_test_room_button.pressed.connect(_on_test_room_pressed)
	_quit_button.pressed.connect(_on_quit_pressed)
	# --host / --join=<ip> (two windows on one PC) go straight to the room, once per run.
	# A Steam invite that launched the game goes there too.
	if Lobby.pending_arg(OS.get_cmdline_user_args()) != "" or Lobby.invite_lobby != 0:
		_open_lobby.call_deferred()


func _open_lobby() -> void:
	get_tree().change_scene_to_file(LOBBY_SCENE)


func _on_play_pressed() -> void:
	Campaign.start_new()
	PlaceDraw.start(get_tree())


func _on_continue_pressed() -> void:
	Campaign.current = Campaign.load_saved()
	PlaceDraw.start(get_tree())


func _on_test_room_pressed() -> void:
	get_tree().change_scene_to_file(TEST_ROOM_SCENE)


func _on_quit_pressed() -> void:
	get_tree().quit()
