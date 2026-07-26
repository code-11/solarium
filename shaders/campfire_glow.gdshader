shader_type canvas_item;
render_mode blend_add;

float hash11(float n) {
	return fract(sin(n) * 43758.5453123);
}

void fragment() {
	vec2 uv = UV - vec2(0.5);
	float dist = length(uv * vec2(1.0, 1.35));
	float glow = smoothstep(0.55, 0.0, dist);

	// layered sine waves + stepped noise for an organic flame flicker
	float flicker = 0.85
		+ 0.12 * sin(TIME * 9.0)
		+ 0.07 * sin(TIME * 23.0 + 1.7)
		+ 0.05 * (hash11(floor(TIME * 14.0)) - 0.5);
	flicker = clamp(flicker, 0.55, 1.15);

	vec3 core = vec3(1.0, 0.62, 0.22);
	vec3 outer = vec3(0.75, 0.2, 0.04);
	vec3 col = mix(outer, core, glow);

	COLOR = vec4(col * flicker, glow * flicker);
}
