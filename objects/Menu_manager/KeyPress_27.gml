if layer_get_visible("Diario_layer") {
	audio_play_sound(book_close, 0, false)
}

if !won and !dead{
	paused = !paused
	update_pause()

}
