shader_type canvas_item;

uniform float intensity : hint_range(0.0, 1.0) = 0.5;
uniform float scanline_strength : hint_range(0.0, 1.0) = 0.4;
uniform float grain_strength : hint_range(0.0, 1.0) = 0.3;
uniform float curvature : hint_range(0.0, 0.5) = 0.05;
uniform float chromatic_aberration : hint_range(0.0, 0.05) = 0.02;
uniform float vignette : hint_range(0.0, 1.0) = 0.3;
uniform bool mode_clean : hint_checkbox = true;
uniform bool mode_retro : hint_checkbox = false;
uniform bool mode_crt : hint_checkbox = false;

uniform vec4 screen_color : hint_color = vec4(1.0, 1.0, 1.0, 1.0);

float rand(vec2 co) {
    return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
    vec2 uv = UV;
    
    // Apply curvature (barrel distortion)
    if (mode_crt && curvature > 0.0) {
        vec2 center = vec2(0.5);
        vec2 offset = uv - center;
        float dist = dot(offset, offset);
        float distort = 1.0 + curvature * dist;
        uv = center + offset * distort;
    }
    
    // Sample texture
    vec4 color = texture(TEXTURE, uv) * screen_color;
    
    if (mode_clean) {
        // No CRT effect
        COLOR = color;
        return;
    }
    
    // Scanlines
    if (mode_retro || mode_crt) {
        float scanline = sin(uv.y * 100.0 + TIME * 5.0) * 0.5 + 0.5;
        scanline = pow(scanline, 3.0) * scanline_strength * intensity;
        color.rgb -= scanline;
    }
    
    // Grain
    if (mode_retro || mode_crt) {
        float noise = rand(uv * vec2(100.0) + TIME) * grain_strength * intensity;
        color.rgb += noise;
    }
    
    // Chromatic aberration
    if (mode_crt && chromatic_aberration > 0.0) {
        vec2 offset = chromatic_aberration * intensity * (uv - 0.5);
        vec3 r = texture(TEXTURE, uv + offset).r;
        vec3 g = texture(TEXTURE, uv).g;
        vec3 b = texture(TEXTURE, uv - offset).b;
        color.rgb = vec3(r, g, b);
    }
    
    // Vignette
    if (mode_retro || mode_crt) {
        vec2 center = vec2(0.5);
        float dist = distance(uv, center);
        float vign = smoothstep(0.8, 0.3, dist) * vignette * intensity;
        color.rgb *= (1.0 - vign);
    }
    
    COLOR = color;
}
