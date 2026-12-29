margin = 5;
depth = 200-margin*2;
width = 300-margin*2;
thickness = 5;
sprue = margin;

module base() {
     square([depth, width]);
}


module side() {
     square([depth-thickness, width]);
}

module buttress() {
     polygon([[0, 0], [0, depth-thickness], [depth, 0]]);
}

module lamp_shield() {
     base();
     translate([depth+sprue, 0]) {
          side();
          translate([(depth-thickness)+sprue, 0]) {
               buttress();
          }
     }
}

translate([margin, margin]) lamp_shield();
