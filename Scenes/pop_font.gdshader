shader_type canvas_item;

//color and distance of outline
uniform vec4 outline_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float outline_width = 2.0;

void fragment() {
	//use the rgba of the textures pixel at the given uv coordinate and apply any color modulation
	//resulting in text_color being the current pixels color in rgba format
	vec4 text_color = texture(TEXTURE, UV) * COLOR;

	// Calculate the UV distance corresponding to one rendered pixel.
	vec2 pixel_x = dFdx(UV);
	vec2 pixel_y = dFdy(UV);

	//create store for highest alpha found checking neighboring pixels
	float outline_alpha = 0.0;

	// check all pixels up to 2 pixels away from this one.
	for (int x = -2; x <= 2; x++) {
		for (int y = -2; y <= 2; y++) {
			vec2 offset = pixel_x * float(x) + pixel_y * float(y);

			//sample the neighbor pixel and store it if it's outline alpha is larger than the current largest
			outline_alpha = max(
				outline_alpha,
				texture(TEXTURE, UV + offset).a
			);
		}
	}

	//output shader/make it actually do something.
	COLOR = vec4(vec3(outline_alpha), 1.0);
}
