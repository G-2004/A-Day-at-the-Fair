shader_type canvas_item;

uniform float cutoff_y = 100.0;

varying vec2 world_position;

//Model_Matrix is like a coordinate relative to the objects position.
//Treats center like 0 0 and a corner as this x y and z away from the objects position
void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	vec4 color = texture(TEXTURE, UV);

	if (world_position.y > cutoff_y) {
		color.a = 0.0;
	}

	COLOR = color;
}
