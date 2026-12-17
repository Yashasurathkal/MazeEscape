shader_type canvas_item;


void fragment() {
	vec4 color = texture(TEXTURE, UV);
	
	if (color.rgb.r > 0.5 &&
	color.rgb.g > 0.5 &&
	color.rgb.b > 0.5) {
		color.a = 0.0;
	}
	COLOR = color;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
