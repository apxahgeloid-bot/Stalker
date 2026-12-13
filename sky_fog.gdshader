shader_type sky;
## Болотное небо Зоны: мутный градиент от земли к зениту.

void sky() {
    float h = clamp(EYEDIR.y, -1.0, 1.0);
    vec3 low = vec3(0.18, 0.19, 0.14);
    vec3 high = vec3(0.42, 0.46, 0.52);
    COLOR = mix(low, high, clamp(h * 0.5 + 0.5, 0.0, 1.0));
}
