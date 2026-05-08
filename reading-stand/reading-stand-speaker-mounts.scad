/* Standoffs and surrounds for speakers: standoffs as there isn't
 * enough depth to the nearby strut, and surrounds to protect them a
 * bit. */

circle_steps=120;

speaker_hole_diameter = 52;

screw_hole_spacing = 42;
screw_hole_diameter = 4;

enclosing_square_size = 55;

/* Large enough to cover the old mounting screw holes, but not large enough to interfere with edges or mains inlets, I hope. */
rim_diameter = 80;
speaker_tips_diameter = 74;

terminals_width = 32;
terminals_depth = 12;

module screw_holes(spacing) {
     translate([-spacing/2, -spacing/2]) circle(d=screw_hole_diameter, $fn=36);
     translate([-spacing/2, spacing/2]) circle(d=screw_hole_diameter, $fn=36);
     translate([spacing/2, -spacing/2]) circle(d=screw_hole_diameter, $fn=36);
     translate([spacing/2, spacing/2]) circle(d=screw_hole_diameter, $fn=36);
}

module standoff_plate() {
     difference() {
          circle(d=rim_diameter, $fn=circle_steps);
          circle(d=speaker_hole_diameter, $fn=circle_steps);
          translate([-terminals_width/2, speaker_hole_diameter/2 - terminals_depth/2]) square([terminals_width, terminals_depth]);
          screw_holes(screw_hole_spacing);
     }
}

module spacer_plate() {
     difference() {
          union() {
               difference() {
                    circle(d=rim_diameter, $fn=circle_steps);
                    translate([-enclosing_square_size/2, -enclosing_square_size/2]) square([enclosing_square_size, enclosing_square_size]);
               }
               difference() {
                    circle(d=rim_diameter, $fn=circle_steps);
                    circle(d=speaker_tips_diameter, $fn=circle_steps);
               }
          }
          rotate(45) screw_holes(48);
     }
}

module face_plate() {
     difference() {
          circle(d=rim_diameter, $fn=circle_steps);
          circle(d=speaker_hole_diameter, $fn=circle_steps);
          for (i = [0:90:270]) {
               rotate(i) translate([(rim_diameter+speaker_hole_diameter)/4, 0]) circle(d=3, $fn=12);
          }
     }
}

/* if (false) { */
/*      /\* cut these two from the same solid wood used for the main structure *\/ */
/*      standoff_plate(); */
/*      translate([rim_diameter*1+10, 0]) face_plate(); */
/* } else { */
/*      /\* cut this one from thin ply *\/ */
/*      spacer_plate(); */
/* } */
spacer_plate();
