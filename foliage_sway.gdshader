shader_type spatial;
## Качание листвы: ветер по вершинам.

uniform float sway_amount: hint_range(0.0, 0.5) = 0.1;

void vertex() {
    VERTEX.x += sin(TIME * 1.7 + VERTEX.z) * sway_amount * VERTEX.y;
    VERTEX.z += cos(TIME * 1.3 + VERTEX.x) * sway_amount * VERTEX.y;
}
