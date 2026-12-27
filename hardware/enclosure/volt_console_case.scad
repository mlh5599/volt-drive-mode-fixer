// ============================================================================
//  volt_console_case.scad -- console enclosure, Volt drive-mode-fixer
// ----------------------------------------------------------------------------
//  Raspberry Pi 3B + PiCAN2 Rev B + SparkFun serial 20x4 LCD (LCD-09568 /
//  ADM2004U-FL-YBS), DB9 facing DOWN. Two bare SCHURTER 6x6 tact switches glued
//  into a bar that screws up against the underside of the top wall, actuators
//  poking through. Sits in front of the passenger-side centre-console
//  post, left edges flush. The mount is still to be designed; the back has M3
//  inserts on the AMPS pattern. All screws are M2.5 button
//  heads into heat-set inserts (the Pi: into the HAT standoffs).
//
//  Frame: X right, Y up, Z toward the viewer; Z=0 is the outside of the back
//  wall, X=Y=0 the middle of the face.
//
//  `*MEASURE` = estimated from photos; see README-console.md.
// ============================================================================

/* [What to render] */
part = "assembly"; // [assembly, tub, front, clamp, fit_inserts, fit_ports, fit_buttons, mock_boards]
$fn = 48;

/* [Boards] */
pi_pcb      = [85, 56, 1.4];
under_pi    = 6;           // Pi underside -> back wall (solder tails, mount inserts)
stack_gap   = 11;          // *MEASURE Pi top face -> PiCAN2 bottom face
pican_pcb   = [65, 56.2, 1.6];
db9_top     = 12.4;        // DB9 flange top above the PiCAN2 top face
db9_from_usb_end = 22.4;   // DB9 centre from the PiCAN2 edge nearest the USB jacks
db9_axis    = 6.2;         // DB9 centre above the PiCAN2 top face
lcd_gap     = 8;           // DB9 top -> LCD PCB back (LCD parts + wiring)

/* [LCD] */
lcd_pcb     = [105, 59.9, 1.6];
lcd_holes   = [93, 55];    // hole grid; NOT centred on the PCB
lcd_hole0   = [2.5, 2.45]; // bottom-left hole from the PCB's bottom-left corner
lcd_bezel   = [87.3, 41.8];
lcd_bezel_c = [48.9, 30.5];// bezel centre from the PCB's bottom-left corner
lcd_bezel_h = 6.5;         // *MEASURE bezel face above the PCB front face
bezel_clear = 0.7;         // window clearance per side

/* [Shell] */
wall    = 2.6;
back_t  = 2.5;
front_t = 2.5;
in_x    = 117.8;
in_y    = 62;
r_out   = 6;
gap     = 0.3;             // slip fit

/* [Heat-set inserts: thread x length x OD] */
// Both bores test-fitted on the fit_inserts strip.
ins25   = [3.4, 4, 3.5];   // bore, length, OD of M2.5x4x3.5
ins3    = [4.7, 4, 5.0];   // bore, length, OD of M3x4x5
clear25 = 3.0;             // M2.5 clearance hole
head25  = [5.4, 1.6];      // counterbore for an M2.5 button head (4.5 x 1.5)

/* [Openings] */
db9_win   = [38, 18];      // must swallow the cable's DB9 hood, not just the shell
usb_win   = [14, 10];      // micro-USB plug overmould
pi_edge_gap = 1.7;         // board edge -> bottom wall (HDMI/USB jacks overhang ~1.5)

/* [Buttons: two bare SCHURTER 6x6 gull-wing switches in a bar] */
// The switches sit in pockets in the bar, wires soldered straight to the legs.
// The bar lifts UP against a pad under the top wall. Its inserts are set on the
// bench (no iron fits upright inside the case); two M2.5x10 come down from the top.
sw_body    = [6.1, 4, 6.1];// measured
sw_h       = 9.4;          // underside -> actuator tip, measured (4 + 5.4)
sw_act_d   = 3.5;          // largest actuator the datasheet lists
sw_hole_d  = 4.3;
sw_fit     = 0.3;          // pocket is this much wider than the body
sw_seat    = 2.0;          // pocket depth in the bar
sw_pitch   = 10;           // SW1 (front) to SW2 (rear), centre to centre
scr_to_sw  = 7.0;          // each screw -> its neighbouring switch
pad_h      = 2.4;          // top wall -> bar; with sw_seat sets how far the actuators stick out
bar        = [10, 6.4, 29.22];// width (X), thickness, length (Z) = sw_pitch + 19.22
bar_x      = -45.3;        // centre line = switches and screws
bar_z0     = 6.79;         // rear end
scr_rear   = 2.61;         // rear end -> rear screw
bar_waist  = 8.6;          // narrower at the switches so the legs stand proud
leg_in     = 1.4;          // legs are 0.7 wide at +-2.25: slot from here...
leg_out    = 3.6;          // ...to here, open right through the bar

/* [Mount points on the back: AMPS] */
amps       = [38.1, 30.17];// three columns, so any neighbouring four are AMPS
amps_x0    = -55.05;       // left column
amps_y     = -3;           // below centre, so the button bar can pass the upper-left boss
mount_l    = 4.8;          // bore depth: M3x4x5 insert plus room for melt
mount_roof = 0.8;          // closed end keeps a long screw off the Pi

/* [Car mock-up, not printed] */
post_w     = 45;           // *MEASURE passenger-side post width (photos: 38-50)
mount_gap  = 10;           // room left behind the case for the future mount

// ---- derived ---------------------------------------------------------------
OX = in_x + 2*wall;   OY = in_y + 2*wall;
z_pi    = back_t + under_pi;
z_pican = z_pi + pi_pcb[2] + stack_gap;
z_ptop  = z_pican + pican_pcb[2];
z_db9   = z_ptop + db9_axis;
z_lcd   = z_ptop + db9_top + lcd_gap;          // LCD PCB back face
z_lcdf  = z_lcd + lcd_pcb[2];                  // LCD PCB front face
OZ      = z_lcdf + lcd_bezel_h;                // bezel ends flush with the face
z_rim   = OZ - front_t;
pi_x1   = 50;                                  // Pi edge at the USB end; jacks must pass the corner bosses
pi_x0   = pi_x1 - pi_pcb[0];                   // SD-card end
pi_y0   = -in_y/2 + pi_edge_gap;
db9_x   = pi_x0 + pican_pcb[0] - db9_from_usb_end;
usb_x   = pi_x0 + 10.6;
usb_z   = z_pi + pi_pcb[2] + 1.4;
lcd_o   = [-lcd_pcb[0]/2, -lcd_pcb[1]/2];
boss    = [in_x/2 - 1.6, in_y/2 - 1.6];
bar_top = in_y/2 - pad_h;                     // bar's upper face
sw_base = bar_top - sw_seat;                  // switch underside
bar_z1  = bar_z0 + bar[2];
sw2_z   = bar_z0 + scr_rear + scr_to_sw;
sw_z    = [sw2_z + sw_pitch, sw2_z];          // SW1, SW2
scr_z   = [sw_z[0] + scr_to_sw, sw_z[1] - scr_to_sw];
echo(str("actuators stick out ", sw_h - sw_seat - pad_h - wall, " mm"));
echo(str("case ", OX, " x ", OY, " x ", OZ, " mm"));

// ---- helpers ---------------------------------------------------------------
module rrect(x, y, r) { offset(r) square([x - 2*r, y - 2*r], center = true); }
module at_pi_holes() for (x = [3.5, 61.5], y = [3.5, 52.5])
    translate([pi_x0 + x, pi_y0 + y, 0]) children();
module at_lcd_holes() for (i = [0, 1], j = [0, 1])
    translate([lcd_o[0] + lcd_hole0[0] + i*lcd_holes[0],
               lcd_o[1] + lcd_hole0[1] + j*lcd_holes[1], 0]) children();
module at_corners() for (sx = [-1, 1], sy = [-1, 1]) scale([sx, sy, 1])
    translate([boss[0], boss[1], 0]) children();
module at_mounts() for (i = [0 : 2], sy = [-1, 1])
    translate([amps_x0 + i*amps[0], amps_y + sy*amps[1]/2, 0]) children();
module at_switches() for (i = [0, 1]) translate([bar_x, 0, sw_z[i]])
    rotate([-90, 0, 0]) children();
module at_bar_screws() for (z = scr_z) translate([bar_x, 0, z])
    rotate([-90, 0, 0]) children();
// Seat for the bar: grows from the back wall, so it prints unsupported.
module bar_pad() translate([-in_x/2 - 0.1, bar_top, back_t - 0.1])
    cube([bar_x + 8.5 + in_x/2 + 0.1, pad_h + 0.1, bar_z1 - back_t + 0.1]);
module bar_cuts() {
    at_switches() {
        translate([-6.5, -3.6, bar_top - 0.1]) cube([13, 7.2, pad_h + 0.1]);     // body, legs
        translate([0, 0, bar_top]) cylinder(h = pad_h + wall + 1, d = sw_hole_d);
    }
    at_bar_screws() {
        translate([0, 0, bar_top - 0.1]) cylinder(h = pad_h + wall + 1, d = clear25);
        translate([0, 0, OY/2 - head25[1]]) cylinder(h = 5, d = head25[0]);
    }
}
// Button bar. Inserts go in from its lower face, so the screws pull them deeper
// instead of out.
module clamp() difference() {
    p = sw_body[0] + sw_fit;
    translate([bar_x - bar[0]/2, bar_top - bar[1], bar_z0]) cube(bar);
    for (s = [-1, 1])            // waist
        translate([bar_x + s*(bar_waist/2 + 5) - 5, bar_top - bar[1] - 1, sw_z[1] - leg_out])
            cube([10, bar[1] + 2, sw_pitch + 2*leg_out]);
    at_switches() {
        translate([-p/2, -p/2, sw_base]) cube([p, p, 9]);
        for (sx = [-1, 1], sz = [-1, 1]) scale([sx, sz, 1])      // leg slots
            translate([sw_body[0]/2, leg_in, 0]) cube([9, leg_out - leg_in, 60]);
    }
    at_bar_screws() translate([0, 0, bar_top - bar[1] - 1]) {
        cylinder(h = bar[1] + 2, d = clear25);
        cylinder(h = 1 + ins25[1] + 0.2, d = ins25[0]);
    }
}

// ---- tub -------------------------------------------------------------------
module tub() difference() {
    union() {
        difference() {
            linear_extrude(z_rim) rrect(OX, OY, r_out);
            translate([0, 0, back_t]) linear_extrude(OZ) rrect(in_x, in_y, r_out - wall);
        }
        at_pi_holes() cylinder(h = z_pi, d = 6.5);
        intersection() {        // corner bosses, tapered so they print unsupported
            linear_extrude(z_rim) rrect(OX, OY, r_out);
            at_corners() hull() {
                translate([0, 0, z_rim - 10]) cylinder(h = 10, d = 8);
                translate([2.5, 2.5, z_rim - 22]) cylinder(h = 1, d = 1);
            }
        }
        at_mounts() cylinder(h = mount_l + mount_roof, d = 8);
        bar_pad();
    }
    at_pi_holes() {             // M2.5 from the back, into the HAT standoffs
        translate([0, 0, -1]) cylinder(h = z_pi + 2, d = 2.9);
        translate([0, 0, -1]) cylinder(h = 1 + 4, d = 5.6);
    }
    at_corners() translate([0, 0, z_rim - 8]) cylinder(h = 9, d = ins25[0]);
    at_mounts() translate([0, 0, -1]) {
        cylinder(h = 1 + ins3[1] + 0.2, d = ins3[0]);
        translate([0, 0, 1 + ins3[1] + 0.19]) cylinder(h = mount_l - ins3[1] - 0.19, d1 = ins3[0], d2 = 3.4);   // tapered roof
    }

    // DB9: open to the rim so the board stack drops straight in
    translate([db9_x - db9_win[0]/2, -OY/2 - 1, z_db9 - db9_win[1]/2])
        cube([db9_win[0], wall + 2, OZ]);
    translate([usb_x - usb_win[0]/2, -OY/2 - 1, usb_z - usb_win[1]/2])
        cube([usb_win[0], wall + 2, usb_win[1]]);
    bar_cuts();

    for (x = [-9, -2, 5, 12, 31, 38, 45]) hull() for (s = [-1, 1])   // back vents
        translate([x, s*13, -1]) cylinder(h = back_t + 2, d = 3);
    for (i = [0 : 8]) translate([-10 + i*7, OY/2 - wall - 1, 10])   // top vents
        cube([3, wall + 2, 22]);
}

// ---- front -----------------------------------------------------------------
module front() difference() {
    union() {
        hull() {
            translate([0, 0, z_rim]) linear_extrude(front_t - 1) rrect(OX, OY, r_out);
            translate([0, 0, OZ - 0.01]) linear_extrude(0.01) rrect(OX - 2, OY - 2, r_out - 1);
        }
        at_lcd_holes() translate([0, 0, z_lcdf]) cylinder(h = z_rim - z_lcdf + 0.1, d = 6.2);
        for (s = [-1, 1])       // side lips locate the front in the tub
            translate([s*(in_x/2 - gap - 0.8) - 0.8, -20, z_rim - 4]) cube([1.6, 40, 4.1]);
        // tongue closes the DB9 notch above the connector
        translate([db9_x - db9_win[0]/2 + gap, -OY/2, z_db9 + db9_win[1]/2])
            cube([db9_win[0] - 2*gap, wall, z_rim - z_db9 - db9_win[1]/2 + 0.1]);
    }
    translate([lcd_o[0] + lcd_bezel_c[0], lcd_o[1] + lcd_bezel_c[1], 0])
        linear_extrude(OZ + 1)
        square([lcd_bezel[0] + 2*bezel_clear, lcd_bezel[1] + 2*bezel_clear], center = true);
    at_lcd_holes() translate([0, 0, z_lcdf - 1]) cylinder(h = 1 + z_rim - z_lcdf + 1.4, d = ins25[0]);
    at_corners() translate([0, 0, z_rim - 1]) cylinder(h = front_t + 2, d = clear25);
}

// top-left corner of the tub only: checks the button bar
module fit_buttons() intersection() {
    tub();
    translate([-OX/2 - 1, bar_top - 5, -1]) cube([OX/2 - 34, 30, bar_z1 + 1]);
}
// bottom edge of the tub only: checks DB9, micro-USB and two Pi screws
module fit_ports() intersection() {
    tub();
    translate([-OX, -OY/2 - 1, -1]) cube([2*OX, 16, OZ + 2]);
}

// Three candidate bores each for M2.5 and M3 inserts, marked beside each.
module fit_inserts() difference() {
    sizes = [3.0, 3.2, 3.4,  4.3, 4.5, 4.7];
    cube([60, 12, 5.6]);
    for (i = [0 : 5]) translate([5 + i*10, 8.4, 0]) {
        translate([0, 0, 0.8]) cylinder(h = 6, d = sizes[i]);
        translate([0, -7.4, 5.1]) linear_extrude(1) text(str(sizes[i]), size = 3.6, halign = "center");
    }
}

// ---- mocks (never printed) -------------------------------------------------
module mock_boards() {
    color("green") translate([pi_x0, pi_y0, z_pi]) cube(pi_pcb);
    color("silver") for (y = [[2.3, 16, 13.5], [22.4, 13.2, 16], [40.4, 13.2, 16]])
        translate([pi_x1 - 18, pi_y0 + y[0], z_pi + pi_pcb[2]]) cube([20.6, y[1], y[2]]);
    color("silver") translate([usb_x - 4, pi_y0 - 1.3, z_pi + pi_pcb[2]]) cube([8, 6, 2.8]);
    color("silver") translate([pi_x0 + 24.5, pi_y0 - 1.5, z_pi + pi_pcb[2]]) cube([15, 11.5, 6.5]);
    color("royalblue") translate([pi_x0, pi_y0, z_pican]) cube(pican_pcb);
    color("black") translate([pi_x0 + 7, pi_y0 + 50, z_pi + pi_pcb[2]]) cube([51, 5, stack_gap]);
    color("black") translate([pi_x0 + 7, pi_y0 + 50, z_ptop]) cube([51, 5, 3.8]);
    color("dimgray") translate([db9_x - 15.4, pi_y0, z_ptop]) cube([30.8, 14, db9_top]);
    color("silver") translate([db9_x - 9, pi_y0 - 6, z_db9 - 4.3]) cube([18, 6, 8.6]);
    color("silver") for (s = [-1, 1]) translate([db9_x + s*12.5, pi_y0, z_db9])
        rotate([90, 0, 0]) cylinder(h = 4.6, d = 5.5);
    color("white") translate([pi_x0 + 57, pi_y0 + 20, z_ptop]) cube([7, 10, 15]);      // LCD plug
    color("firebrick") difference() {
        translate([lcd_o[0], lcd_o[1], z_lcd]) cube(lcd_pcb);
        at_lcd_holes() translate([0, 0, z_lcd - 1]) cylinder(h = 4, d = 2.6);
    }
    color("white") translate([lcd_o[0] + 65, lcd_o[1] + 54.5, z_lcd - 13]) cube([10, 5.4, 13]);
    color("yellowgreen") translate([lcd_o[0] + lcd_bezel_c[0] - lcd_bezel[0]/2,
        lcd_o[1] + lcd_bezel_c[1] - lcd_bezel[1]/2, z_lcdf]) cube([lcd_bezel[0], lcd_bezel[1], lcd_bezel_h]);
    color("gold") at_switches() translate([0, 0, sw_base]) {      // legs splayed straight out
        translate([-sw_body[0]/2, -sw_body[2]/2, 0]) cube([sw_body[0], sw_body[2], sw_body[1]]);
        for (sy = [-1, 1]) translate([-6, sy*2.25 - 0.35, 0.9]) cube([12, 0.7, 0.3]);
        cylinder(h = sw_h, d = sw_act_d);
    }
    color("orange") at_bar_screws() {       // M2.5x10 button head
        translate([0, 0, OY/2 - head25[1]]) cylinder(h = 1.5, d = 4.5);
        translate([0, 0, OY/2 - head25[1] - 10]) cylinder(h = 10.1, d = 2.4);
    }
    color("orange") at_lcd_holes() {        // M2.5x6 button head
        translate([0, 0, z_lcd - 1.5]) cylinder(h = 1.5, d = 5);
        translate([0, 0, z_lcd - 0.1]) cylinder(h = 6.1, d = 2.4);
    }
}
module ring(i, id) difference() { cylinder(h = i[1], d = i[2]); translate([0, 0, -1]) cylinder(h = 9, d = id); }
module mock_inserts() {
    color("khaki") at_bar_screws() translate([0, 0, bar_top - bar[1]]) ring(ins25, 2.5);
    color("tomato") at_lcd_holes() translate([0, 0, z_lcdf]) ring(ins25, 2.5);
    color("goldenrod") { at_corners() translate([0, 0, z_rim - ins25[1]]) ring(ins25, 2.5); at_mounts() ring(ins3, 3); }
}
module mock_post() {
    color("tan") translate([-OX/2, -80, -mount_gap - 50]) cube([post_w, 205, 50]);
    color("slategray") translate([-OX/2 + post_w/2, 0, -mount_gap - 1]) {
        translate([-9, -26, 0]) cube([18, 52, 3]);           // parking brake
        for (y = [46, 68]) translate([-9, y, 0]) cube([18, 21, 2.5]);   // door locks
        translate([-13, 103, 0]) cube([26, 10, 2.5]);        // hazard lights
    }
}

// ---- selector (printable parts come out in print orientation) --------------
if (part == "tub") tub();
else if (part == "front") translate([0, 0, OZ]) rotate([180, 0, 0]) front();
else if (part == "fit_buttons") fit_buttons();
else if (part == "clamp") translate([0, 0, -(bar_top - bar[1])]) rotate([90, 0, 0]) clamp();
else if (part == "fit_inserts") fit_inserts();
else if (part == "fit_ports") fit_ports();
else if (part == "mock_boards") mock_boards();
else if (part == "tub_raw") tub();
else if (part == "front_raw") front();
else if (part == "clamp_raw") clamp();
else if (part == "inserts_raw") mock_inserts();
else if (part == "post_raw") mock_post();
else {
    color("dimgray") tub();
    color("gray") front();
    color("silver") clamp();
    mock_inserts();
    mock_boards();
    mock_post();
}
