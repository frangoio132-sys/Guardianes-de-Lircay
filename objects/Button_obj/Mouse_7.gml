
switch button_id{
	case 0: // resume
        Menu_manager.paused = false
        Menu_manager.update_pause()
		break;
	case 1: // back to pause menu
		if layer_get_visible("Diario_layer") {
			audio_play_sound(book_close, 0, false)
		}
		layer_set_visible("Pause_layer", true)
		layer_set_visible("Diario_layer", false)
		break;
	case 2: // boton paraw ver el diario
		audio_play_sound(map_open, 0, false, 0.6)
		layer_set_visible("Pause_layer", false)
		layer_set_visible("Diario_layer", true)
		break;
	case 3: // load button
		Menu_manager.load()
		break;
	case 4: //siguiente pagina
		Menu_manager.next_page()
		break;
	case 5: //pagina anterior
		Menu_manager.last_page()
		break;
	case 6: //Nivel Hugo
		room_goto(RoomLvl2)
		break;
	case 7: //Nivel Juan
		room_goto(Room1)
		break;
	case 8: // Salir
		game_end()
		break;
	case 9: //volver al inicio
		room_goto(Inicio)
		Menu_manager.paused = false
        Menu_manager.update_pause()
		break;
	case 10:
		room_goto(Seleccionar_personaje)
		break;
}