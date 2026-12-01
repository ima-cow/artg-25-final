shader_type canvas_item;

uniform sampler2D noise_tex : repeat_enable;
uniform float noise_scale : hint_range(0.01, 2.0) = 0.2; // Smaller = much larger patches
uniform vec2 scroll_velocity = vec2(0.03, 0.02); // Controls direction & speed
uniform float strength : hint_range(0.0, 1.0) = 0.6;
uniform float midpoint : hint_range(0.0, 1.0) = 0.7;

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);

	// Scale UVs down to zoom in on noise, then pan over time
	vec2 noise_uv = UV * noise_scale + (TIME * scroll_velocity);
	float n = texture(noise_tex, noise_uv).r;

	// Darken-biased brightness adjustment
	float offset = (n - midpoint) * strength;
	vec3 adjusted = clamp(tex_color.rgb + vec3(offset), 0.0, 1.0);

	COLOR = vec4(adjusted, tex_color.a);
}