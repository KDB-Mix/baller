shader_type canvas_item;

uniform sampler2D mask;
uniform vec4 main_color: source_color = vec4(0, 0, 0, 1);
uniform vec4 blob_color: source_color = vec4(1, 1, 1, 1);

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	COLOR.rgb = main_color.rgb + blob_color.rgb*(texture(mask, UV).r + sin(TIME)*.2);
	COLOR.a = main_color.a + blob_color.a*(texture(mask, UV).r * sin(TIME)*.2);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
