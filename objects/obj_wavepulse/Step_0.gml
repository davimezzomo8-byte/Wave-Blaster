tempo += 1;


var dx = lengthdir_x(speed_base, direction);
var dy = lengthdir_y(speed_base, direction);

x0 += dx;
y0 += dy;

var ang_perp = direction + 90;
var desloc = sin(tempo * frequencia) * amplitude;

x = x0 + lengthdir_x(desloc, ang_perp);
y = y0 + lengthdir_y(desloc, ang_perp);

escala += 0.05;


image_xscale = escala;
image_yscale = escala;
