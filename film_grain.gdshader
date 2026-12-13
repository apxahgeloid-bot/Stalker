shader_type canvas_item;
## Зерно плёнки ТЧ: шум поверх HUD.

uniform float strength: hint_range(0.0, 0.2) = 0.05;
uniform sampler2D screen_tex: hint_screen_texture, filter_linear_mipmap;

float rnd(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }

void fragment() {
    vec4 base = texture(screen_tex, SCREEN_UV);
    float g = rnd(SCREEN_UV * vec2(1920.0, 1080.0) + vec2(TIME * 60.0));
    COLOR = base + vec4(vec3((g - 0.5) * strength), 0.0);
}
