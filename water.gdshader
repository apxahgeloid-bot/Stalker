shader_type spatial;
## Радиоактивная вода: рябь и зеленоватое свечение.

uniform vec4 water_color: source_color = vec4(0.15, 0.3, 0.2, 0.8);

void vertex() {
    VERTEX.y += sin(VERTEX.x * 0.5 + TIME * 1.5) * 0.08 + cos(VERTEX.z * 0.4 + TIME) * 0.06;
}

void fragment() {
    ALBEDO = water_color.rgb;
    EMISSION = vec3(0.1, 0.35, 0.15) * (0.6 + 0.4 * sin(TIME * 2.0));
    ROUGHNESS = 0.15;
}
