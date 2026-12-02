board_width = 26;
board_height = 55;

border = 10;

mounting_hole_size = 3;
mounting_hole_offset = border/2;

overall_width = board_width+border*2;
overall_height = board_height+border*2;

sprue = 5;

module plate() {
     difference() {
          square([overall_width, overall_height]);
          translate([mounting_hole_offset, mounting_hole_offset]) circle(d=mounting_hole_size);
          translate([overall_width-mounting_hole_offset, mounting_hole_offset]) circle(d=mounting_hole_size);
          translate([mounting_hole_offset, overall_height-mounting_hole_offset]) circle(d=mounting_hole_size);
          translate([overall_width-mounting_hole_offset, overall_height-mounting_hole_offset]) circle(d=mounting_hole_size);
     }
}

module base_plate() {
     difference() {
          plate();
          usb_cutout();
     }
}

module usb_cutout() {
     translate([border+5, -1]) square([15, border+2]);
}

module carrier_plate() {
     difference() {
          plate();
          translate([border, border]) square([board_width, board_height]);
          usb_cutout();
     }
}

module retainer_plate() {
     difference() {
          plate();
          translate([border, border]) {
               translate([0, 25]) square([7, 11]);
               translate([2, 52]) square([2.54 * 8, 2.54]);
          }
          usb_cutout();
     }
}

three_d = true;

module board_holder() {
     if (three_d) {
          base_plate();
          translate([0, 0, 25]) carrier_plate();
          translate([0, 0, 50]) carrier_plate();
          translate([0, 0, 75]) retainer_plate();
     } else {
          base_plate();
          translate([overall_width+sprue, 0]) carrier_plate();
          translate([0, overall_height+sprue]) carrier_plate();
          translate([overall_width+sprue, overall_height+sprue]) retainer_plate();
     }
}

board_holder();
