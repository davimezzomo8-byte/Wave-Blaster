draw_set_halign(fa_center);
draw_set_valign(fa_top);


draw_set_font(fontGame);

var xx = room_width/2;
var yy = room_height/2;

// Títulos
draw_text(xx, yy - 384, "WAVE BLASTER");	

// Opções
draw_text(xx, yy,     (option == 0 ? "> PLAY <"   : "PLAY"));
draw_text(xx, yy + 40,(option == 1 ? "> OPTIONS <"  : "OPTIONS"));
draw_text(xx, yy + 80,(option == 2 ? "> QUIT <"    : "QUIT"));
