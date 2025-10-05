varying vec3 vuDepthColor;
varying vec3 vuSurfaceColor;
varying float vElevation;
uniform float uColorOffset;
uniform float uColorMultiplier;

void main(){

    float mixStrength = (vElevation + uColorOffset) * uColorMultiplier;

    vec3 color = mix(vuDepthColor,vuSurfaceColor,mixStrength);

    gl_FragColor = vec4(color, 1.0);
    #include <colorspace_fragment>
}