#version 460 core

#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;
uniform float uProgress;
uniform sampler2D uImage;

out vec4 fragColor;

void main() {
    vec2 st = FlutterFragCoord().xy / uSize;
    float maxBlocks = 64.0;
    
    // As progress goes 0.0 -> 1.0, blockSize goes 64.0 -> 1.0
    float blockSize = mix(maxBlocks, 1.0, uProgress);
    
    vec2 pixelatedSt = floor(st * uSize / blockSize) * blockSize / uSize;
    fragColor = texture(uImage, pixelatedSt);
}