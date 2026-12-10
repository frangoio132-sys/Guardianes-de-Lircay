if event_data[? "event_type"] == "sprite event"{
	if event_data[? "message"] == "footstep"{
		
		audio_play_sound(ds_list_find_value(footsteps, irandom_range(0, 3)), 0, false, 0.4)
	}
}
	