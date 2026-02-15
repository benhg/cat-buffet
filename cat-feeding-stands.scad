// OpenSCAD model for two separate cat feeding stands.
// Units: millimeters. 1 inch = 25.4 mm.

// -------- User-tunable settings --------
part = "water_full"; // options listed near bottom

angle_deg = 15;
target_front_lip_height = 150; // height at the lower/front edge of the angled top

printer_max = [204, 153, 145]; // build volume (X, Y, Z)
split_z = 110; // Z split for printing in two stacked parts (must be <= printer_max[2])

// Water bowl (round)
water_bowl_outer_d = 140;
water_lip_width = 10;

// Feeder footprint (shelf)
feeder_w = 190;
feeder_d = 310;

// Common geometry
plate_thickness = 6;
wall_thickness = 8;
front_lip_height = 10;
front_lip_thickness = 6;

// Bottom pads
pad_size = 22;
pad_height = 6;

// Alignment + fasteners (feeder only)
tab_w = 24;
tab_d = 8;
tab_h = 14;
tab_clear = 0.4;
tab_z = 40;

ear_w = 26;
ear_d = 14;
ear_h = 20;
ear_z = 70;
bolt_d = 4.2; // M4 clearance

// -------- Derived values --------
function back_height(front_h, depth, angle) = front_h + depth * sin(angle);

water_w = 150;
water_d = 150;
water_support_d = water_bowl_outer_d - (2 * water_lip_width) + 2; // +2mm clearance
water_back_h = back_height(target_front_lip_height, water_d, angle_deg);
water_h_max = water_back_h + plate_thickness + front_lip_height;

split_y = feeder_d / 2;
feeder_back_h = back_height(target_front_lip_height, feeder_d, angle_deg);
feeder_h_max = feeder_back_h + plate_thickness + front_lip_height;

// -------- Building blocks --------
module side_wall(x_pos, width, depth, front_h, back_h, wall_t) {
  hull() {
    translate([x_pos, 0, 0]) cube([wall_t, wall_t, front_h]);
    translate([x_pos, depth - wall_t, 0]) cube([wall_t, wall_t, back_h]);
  }
}

module frame(width, depth, front_h, angle, wall_t) {
  back_h = back_height(front_h, depth, angle);
  side_wall(0, width, depth, front_h, back_h, wall_t);
  side_wall(width - wall_t, width, depth, front_h, back_h, wall_t);
  translate([0, 0, 0]) cube([width, wall_t, front_h]); // front brace
  translate([0, depth - wall_t, 0]) cube([width, wall_t, back_h]); // back brace
}

module angled_plate(width, depth, thickness, angle, front_h) {
  translate([0, 0, front_h])
    rotate([angle, 0, 0])
      cube([width, depth, thickness]);
}

module angled_plate_with_hole(width, depth, thickness, angle, front_h, hole_d) {
  translate([0, 0, front_h])
    rotate([angle, 0, 0])
      difference() {
        cube([width, depth, thickness]);
        translate([width / 2, depth / 2, -1])
          cylinder(h = thickness + 2, d = hole_d, $fn = 96);
      }
}

module angled_front_lip(width, thickness, angle, front_h, lip_h, lip_t) {
  translate([0, 0, front_h])
    rotate([angle, 0, 0])
      translate([0, 0, thickness])
        cube([width, lip_t, lip_h]);
}

module water_stand_full() {
  union() {
    bottom_pads(water_w, water_d, pad_size, pad_height);
    frame(water_w, water_d, target_front_lip_height, angle_deg, wall_thickness);
    angled_plate_with_hole(water_w, water_d, plate_thickness, angle_deg, target_front_lip_height, water_support_d);
  }
}

module feeder_stand_full() {
  difference() {
    union() {
      bottom_pads(feeder_w, feeder_d, pad_size, pad_height);
      frame(feeder_w, feeder_d, target_front_lip_height, angle_deg, wall_thickness);
      angled_plate(feeder_w, feeder_d, plate_thickness, angle_deg, target_front_lip_height);
      angled_front_lip(feeder_w, plate_thickness, angle_deg, target_front_lip_height, front_lip_height, front_lip_thickness);
      connector_ears();
    }
    bolt_holes();
  }
}

module slice_z(zmin, zmax, width, depth) {
  intersection() {
    children();
    translate([-1, -1, zmin]) cube([width + 2, depth + 2, zmax - zmin]);
  }
}

module slice_y(ymin, ymax, width, depth, height) {
  intersection() {
    children();
    translate([-1, ymin, -1]) cube([width + 2, ymax - ymin, height + 2]);
  }
}

module bottom_pads(width, depth, pad, height) {
  translate([0, 0, 0]) cube([pad, pad, height]);
  translate([width - pad, 0, 0]) cube([pad, pad, height]);
  translate([0, depth - pad, 0]) cube([pad, pad, height]);
  translate([width - pad, depth - pad, 0]) cube([pad, pad, height]);
}

module alignment_tabs() {
  translate([0, split_y - tab_d, tab_z]) cube([tab_w, tab_d, tab_h]);
  translate([feeder_w - tab_w, split_y - tab_d, tab_z]) cube([tab_w, tab_d, tab_h]);
}

module alignment_slots() {
  slot_d = tab_d + (2 * tab_clear);
  translate([-tab_clear, split_y - tab_clear, tab_z - tab_clear])
    cube([tab_w + (2 * tab_clear), slot_d, tab_h + (2 * tab_clear)]);
  translate([feeder_w - tab_w - tab_clear, split_y - tab_clear, tab_z - tab_clear])
    cube([tab_w + (2 * tab_clear), slot_d, tab_h + (2 * tab_clear)]);
}

module connector_ears() {
  translate([0, split_y - (ear_d / 2), ear_z]) cube([ear_w, ear_d, ear_h]);
  translate([feeder_w - ear_w, split_y - (ear_d / 2), ear_z]) cube([ear_w, ear_d, ear_h]);
}

module bolt_holes() {
  translate([ear_w / 2, split_y, ear_z + (ear_h / 2)])
    rotate([90, 0, 0]) cylinder(h = ear_d + 2, d = bolt_d, center = true, $fn = 48);
  translate([feeder_w - (ear_w / 2), split_y, ear_z + (ear_h / 2)])
    rotate([90, 0, 0]) cylinder(h = ear_d + 2, d = bolt_d, center = true, $fn = 48);
}

// -------- Part selection --------
// Water: water_full, water_lower, water_upper
// Feeder: feeder_front_full, feeder_back_full, feeder_front_lower, feeder_front_upper, feeder_back_lower, feeder_back_upper

if (part == "water_full") {
  water_stand_full();
}
if (part == "water_lower") {
  slice_z(0, split_z, water_w, water_d) water_stand_full();
}
if (part == "water_upper") {
  slice_z(split_z, water_h_max, water_w, water_d) water_stand_full();
}

if (part == "feeder_front_full") {
  union() {
    slice_y(0, feeder_d / 2, feeder_w, feeder_d, feeder_h_max) feeder_stand_full();
    alignment_tabs();
  }
}
if (part == "feeder_back_full") {
  difference() {
    slice_y(feeder_d / 2, feeder_d, feeder_w, feeder_d, feeder_h_max) feeder_stand_full();
    alignment_slots();
  }
}
if (part == "feeder_front_lower") {
  slice_z(0, split_z, feeder_w, feeder_d / 2)
    union() {
      slice_y(0, feeder_d / 2, feeder_w, feeder_d, feeder_h_max) feeder_stand_full();
      alignment_tabs();
    }
}
if (part == "feeder_front_upper") {
  slice_z(split_z, feeder_h_max, feeder_w, feeder_d / 2)
    union() {
      slice_y(0, feeder_d / 2, feeder_w, feeder_d, feeder_h_max) feeder_stand_full();
      alignment_tabs();
    }
}
if (part == "feeder_back_lower") {
  difference() {
    slice_z(0, split_z, feeder_w, feeder_d / 2)
      slice_y(feeder_d / 2, feeder_d, feeder_w, feeder_d, feeder_h_max)
        feeder_stand_full();
    alignment_slots();
  }
}
if (part == "feeder_back_upper") {
  difference() {
    slice_z(split_z, feeder_h_max, feeder_w, feeder_d / 2)
      slice_y(feeder_d / 2, feeder_d, feeder_w, feeder_d, feeder_h_max)
        feeder_stand_full();
    alignment_slots();
  }
}
