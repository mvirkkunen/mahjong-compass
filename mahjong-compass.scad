#include <BOSL2/std.scad>

tile_width = 21.5;
tile_height = 26;
height = 6;
dice_size = 10;
stick_len = 70;
stick_width = 6.5;
arrow = false;

// ====================

$fn = 90;
E = 0.01;

// perfect size for 5 tiles + one rotated riichi tile
size = (tile_width * 5) + tile_height;
echo(str("Size: ", size, "mm"));

module decals() {
  module wind(name) {
    translate([0, -(size * 0.5 - 35)])
      scale(0.22)
        translate([-53.5, -70.5])
          import(str("decals/", name, ".svg"));
  }

  zrot(0) wind("Ton");
  zrot(90) wind("Nan");
  zrot(180) wind("Shaa");
  zrot(270) wind("Pei");
  
  if (arrow) {
    for (a = [0:90:270]) {
      rotate(a + 25) stroke(arc(d=size * 0.5 + 5, angle=40), width=1.3, endcap2="arrow2");
    }
  }
}

module main() {
  color("lightgrey") {
    difference() {
      intersection() {
        // Main body
        cuboid([size, size, height], anchor=BOTTOM, rounding=4, edges="Z");
        
        // Rounded corners
        hull() for (a = [0, 90, 180, 270]) {
          zrot(45 + a) left(sqrt(2) * (size * 0.5 - 4)) zcyl(h=height, r=4, chamfer2=1, anchor=BOTTOM);
        }
      }
      
      // Riichi stick indents
      for (a = [0:90:270]) {
        up(height - 1.5 + E)
          zrot(a)
            back(size * 0.5 - stick_width * .5 - 8)
              prismoid([stick_len, stick_width], [stick_len + 6, stick_width + 6], 1.5, anchor=BOTTOM, rounding=1);
      }
      
      // Dice indents
      for (a = arrow ? [45] : [45, 225]) {
        up(height - 3 + E)
          zrot(a)
            back(arrow ? 0 : (size * 0.5 - 25)) zrot(90)
              prismoid([dice_size * 2, dice_size], [dice_size * 2 + 0, dice_size + 0], 3, anchor=BOTTOM, rounding=1);
      }
    }
  }

  // Winds
  color("black") {
    up(height) linear_extrude(0.6) decals();
  }
}

main();
