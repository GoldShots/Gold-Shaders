#version 330 compatibility
#define TORCH_WARMTH 0.0 // [0.0 0.15 0.35 0.5 0.75] Warmth added to block lighting.
#define HELD_LIGHT_STRENGTH 1.0 // [0.0 0.25 0.5 0.75 1.0] Brightness of held lights.

uniform sampler2D gtexture; // Gives the terrain shader access to Minecraft's block texture atlas. 
uniform sampler2D lightmap; // Lightmap is the texture that turns a combination of block light and sky light into a lighting color.
uniform int heldBlockLightValue; // Held lighting number by Iris. 
uniform float alphaTestRef; // Supplies opacity cutoff

in vec2 texcoord; // The input from the vertex shader
in vec2 lightmapCoord; // The input from the vertex shader

in vec4 vertexColor; // The tint sent from the vertex shader with vertexColor = gl_Color; Used for biome colors and tints.
in vec3 viewPos; // The view position input. 

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 color; // Makes color the RGBA value the shader will output. 

void main() {
    color = texture(gtexture, texcoord); // The block texture atlas

    if (color.a < alphaTestRef) discard; // If the opacity is below the cutoff, discard stops drawing the fragment. 

    color *= vertexColor; // Multiplies the samples color by Minecraft's vertex tint


    // Cool things start below! :)


    float distanceToPlayer = length(viewPos);
    float heldLight = max(float(heldBlockLightValue) - distanceToPlayer, 0.0);

    vec2 lighting = lightmapCoord;
    float heldLightCoord = (heldLight * HELD_LIGHT_STRENGTH + 0.5) / 16.0;
    lighting.x = max(lighting.x, heldLightCoord);

    color.rgb *= texture(lightmap, lighting).rgb;
    color.b *= 1.0 - TORCH_WARMTH * max(lighting.x - lighting.y, 0.0);
}