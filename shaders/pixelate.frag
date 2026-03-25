// This is GLSL (the shader's language)
#version 460 core

#include <flutter/runtime_effect.glsl>

uniform vec2 uSize;       // The size of the image
uniform float uProgress;   // The progress (0.0 clear to 1.0 pixelated)
uniform sampler2D uImage;  // The actual texture of the image

out vec4 fragColor; // The color output of this pixel

void main() {
    // 1. Convert pixel coordinate to texture coordinate
    vec2 st = FlutterFragCoord().xy / uSize;
    
    // 2. Define the max pixel block size (e.g., 64x64 blocks)
    float maxBlocks = 64.0;
    
    // 3. Calculate the current level of pixelation (higher means larger blocks)
    // When progress is 0.0 (app start), blockSize is maxBlocks (pixelated).
    // When progress is 1.0, blockSize is 1.0 (clear image).
    float blockSize = mix(maxBlocks, 1.0, uProgress);
    
    // 4. Group pixels into blocks based on current blockSize
    vec2 pixelatedSt = floor(st * uSize / blockSize) * blockSize / uSize;
    
    // 5. Output the single color for the entire block
    fragColor = texture(uImage, pixelatedSt);
}