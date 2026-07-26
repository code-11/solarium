shader_type canvas_item;

uniform vec4 top_color : source_color = vec4(0.035, 0.035, 0.075, 1.0);
uniform vec4 horizon_color : source_color = vec4(0.52, 0.24, 0.17, 1.0);
uniform vec4 bottom_color : source_color = vec4(0.045, 0.03, 0.045, 1.0);

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
	return fract(p.x * p.y);
}

void fragment() {
	vec2 uv = UV;
	float horizon_y = 0.55;
	vec3 col;
	if (uv.y < horizon_y) {
		float t = uv.y / horizon_y;
		col = mix(top_color.rgb, horizon_color.rgb, pow(t, 1.6));
	} else {
		float t = (uv.y - horizon_y) / (1.0 - horizon_y);
		col = mix(horizon_color.rgb, bottom_color.rgb, t);
	}

	// sparse twinkling stars in the upper sky
	vec2 star_uv = uv * vec2(160.0, 90.0);
	vec2 grid = floor(star_uv);
	float star_rand = hash21(grid);
	if (star_rand > 0.986 && uv.y < 0.5) {
		float twinkle = 0.5 + 0.5 * sin(TIME * 3.0 + star_rand * 100.0);
		col += vec3(twinkle * smoothstep(0.5, 0.0, uv.y) * 0.8);
	}

	// soft vignette to keep focus on the fire
	vec2 vpos = uv - vec2(0.5);
	float vig = smoothstep(0.95, 0.35, length(vpos * vec2(1.0, 1.15)));
	col *= mix(0.5, 1.0, vig);

	COLOR = vec4(col, 1.0);
}
