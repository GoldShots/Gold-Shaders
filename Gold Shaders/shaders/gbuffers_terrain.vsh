#version 330 compatibility

out vec2 texcoord; // This is passed to the fragment shader (A point on a block texture)
out vec2 lightmapCoord; // Tells the fragment shader where to look up the lighting. .x is block light from torches, .y is sky light.
out vec4 vertexColor; // vertexColor is an output
out vec3 viewPos; // This will be used to see how far a point is from the camera

void main() {
    gl_Position = ftransform(); // Takes the vertex position and applies the game's transformations, including camera view and perspective.
    viewPos = (gl_ModelViewMatrix * gl_Vertex).xyz; // Outputting viewPos
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy; // gl_TextureCoord0 is the texture coordinate MC supplies for the vertex. gl_TextureMatrix[0] applies the game's texture coordiante transforma, and .xy takes the two numbers we need for texcoord.
    lightmapCoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy; // The lightmap coordinate are in the second index. 

    vertexColor = gl_Color; // The color MC supplies for the vertex. 
}