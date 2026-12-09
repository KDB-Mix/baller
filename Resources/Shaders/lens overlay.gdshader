shader_type canvas_item;

uniform sampler2D lens_mask;
uniform vec4 color_pick: source_color = vec4(0, 0, 0, 1);
uniform float lens_size = 0.0;

void fragment() {
	float size = lens_size;
	vec4 color = color_pick;
	if (texture(lens_mask, UV).r >= size) color.a = 1.0;
	else color.a = 0.0;
		
	COLOR = color;
}
