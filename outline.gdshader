shader_type canvas_item;
render_mode unshaded;

uniform bool onoff = false;

void vertex() {
	//later bullshit
}

void fragment() {
	//if(VERTEX >= 255.0){//COLOR.a > 0.0
		if(COLOR.a > 0.0){
			if(onoff){
				COLOR = vec4(1,1,1,1);
			}
		}
	//}

	// Called for every pixel the material is visible on.
}
