draw_set_halign(fa_center);
draw_set_valign(fa_top);


draw_set_font(fontGame); 

var xx = room_width/2;
var yy = room_height/2;

// Títulos
draw_text(xx, yy - 384, "YOU DIED");	

// Opções
draw_text(xx, yy,     (option == 0 ? "> BACK <"   : "BACK"));
draw_text(xx, yy + 40,(option == 1 ? "> PLAY AGAIN <"  : "PLAY AGAIN"));
draw_text(xx, yy + 80,(option == 2 ? "> QUIT <"    : "QUIT"));


draw_text(150, 10, "KILLS: " + string(global.kills))
