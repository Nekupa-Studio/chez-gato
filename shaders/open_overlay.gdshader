shader_type canvas_item;

uniform vec4 bg_color: source_color;
uniform vec4 fg_color: source_color;

vec2 toCylindCoords(vec2 inp) {
	vec2 res;
	
	res.x = length(inp);
	res.y = atan(res.y/res.x) * 180.0 / PI;
	
	return res;
	
}

void fragment() {
	vec2 newUV = toCylindCoords(UV);
	
	COLOR = fg_color;
	if (newUV.y <= 180.0) {
		COLOR = bg_color;
	}
	
}

