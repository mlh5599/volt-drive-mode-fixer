# Console enclosure: Pi 3B / PiCAN2 Rev B / SparkFun 20×4 LCD

Sits in front of the passenger-side centre-console post, over the
parking-brake switch, with the left edge of the case flush with the left edge
of the post. **DB9 and micro-USB both face down.** Two bare switch tops stick
out of the top.

Model: [`volt_console_case.scad`](volt_console_case.scad). Ready-made STLs at
the default sizes: [`stl/console_*.stl`](stl/).

![assembly](console_assembly.png)

About 123 × 67 × 51 mm. Printed parts:

| Part | What it is |
|---|---|
| `tub` | body; boards screw to its back wall, which also has the mounting points |
| `front` | face plate; carries the LCD |
| `clamp` | button bar; holds the two switches and two inserts |
| `fit_inserts` | test strip for insert bores |

**There is no mount yet.** The case only provides the holes for one (section 5).

## 1. Check these before printing the big parts

Board sizes came from photos and published drawings. Test-fitted so far: the
insert bores, the DB9 and micro-USB openings, and the switch pockets in the
button bar. The rest is unproven.

| Parameter | Default | Check |
|---|---|---|
| `stack_gap` | 11 | Pi top face to PiCAN2 bottom face |
| `lcd_bezel_h` | 6.5 | LCD metal bezel above its PCB; an error only makes the screen sit slightly proud or recessed |
| `db9_win` | 38 × 18 | OBD cable's DB9 hood; test-fitted, good |
| `usb_win` | 14 × 10 | micro-USB plug's moulding; test-fitted, good |
| `sw_body`, `sw_h` | 6.1 × 4 × 6.1, 9.4 | switch body, and underside to actuator tip; measured, pocket test-fitted, good |
| `ins25`, `ins3` | 3.4, 4.7 | M2.5 and M3 insert bores; confirmed on the test strip |

Print these first:

1. **`fit_inserts`**: three bores for each insert size (M2.5: 3.0, 3.2, 3.4; M3:
   4.3, 4.5, 4.7). Already done: 3.4 and 4.7 fit best. Repeat it only for a
   different printer, filament or insert kit, then change `ins25` and `ins3`.
2. **`fit_buttons`** and **`clamp`**: the top-left corner and the button bar. Fit
   the bar with its switches and press both.
3. **`fit_ports`**: the bottom edge. Try the boards, DB9 cable and USB plug.

Then print `front` and offer up the LCD before committing to `tub`.

## 2. Button bar

Two bare SCHURTER 6 × 6 mm gull-wing switches sit in 2 mm deep pockets in
`clamp`, with wires soldered straight to their legs. There is no circuit board.
The bar goes in from below and screws **up** against a pad under the top wall,
and the bare actuators stick out of the case by about 2.4 mm.

```
      10 mm
    +-------+  <- front end (toward the LCD)
    |  (o)  |  26.61 mm   screw
    |       |
   =| [SW1] |= 19.61 mm   = legs, out both sides
    |       |             29.2 mm long, 6.4 mm thick
    |       |
   =| [SW2] |=  9.61 mm
    |       |
    |  (o)  |   2.61 mm   screw
    +-------+  <- rear end (0 mm), 4.3 mm from the back wall
```

- The buttons are 10 mm apart, centre to centre.
- The legs must point **left and right**, into the open slots.
- Legs directly across the body from each other are already joined inside the
  switch. Solder one wire to each of the two legs on the **same side**; the side
  facing the Pi is easiest. The other two legs stay unused.
- Splayed legs can reach 6 mm from the switch centre. Trim anything longer.
- The switches measured 9.4 mm tall. The datasheet lists 8.0 mm for 1301.9318
  and 9.5 mm for 1301.9319. For the 8.0 mm one, set `sw_h = 8.0` and
  `pad_h = 1.0`, and use M2.5×8 screws, or it will stick out only 1 mm.

## 3. Export and print

    openscad -D 'part="tub"' -o stl/console_tub.stl volt_console_case.scad

Same for `front`, `clamp`, `fit_inserts`, `fit_ports`, `fit_buttons`. They export in print
orientation.

- **PETG or ASA, not PLA**, which softens in a parked car.
- 0.2 mm layers, 4 walls, 30 % infill, no supports.

## 4. Hardware

Inserts are named thread × length × outside diameter, as on the kit's labels.

| Qty | Screw | Insert | For |
|---|---|---|---|
| 4 | M2.5×8 button head | M2.5×4×3.5 | front to tub |
| 2 | M2.5×10 button head | M2.5×4×3.5, in `clamp` | button bar; heads sit flush in the top |
| 4 | M2.5×6 button head, **no longer** | M2.5×4×3.5 | LCD to front |
| 6 | M3, length to suit the mount | M3×4×5 | back mounting points |
| 2–4 | M2.5×10 button head | none | back wall, through the Pi, into the 11 mm standoffs |
| 2 | M2.5×6 + M2.5 × 11 mm standoff | none | optional, for the two empty GPIO-side corners |

Plus the two switches (SW1 / SW2).

## 5. Mounting points

Six M3 inserts in two rows 30.17 mm apart and three columns 38.1 mm apart.
Any four neighbouring holes make the standard AMPS pattern, so many
off-the-shelf phone and radio brackets line up, as well as a printed mount.

- The left column is 6.45 mm from the left edge of the case. It sits
  directly in front of the post, which is where a mount would grab.
- The pattern's centre is 3 mm below the centre of the case.
- Screws may enter the back by **up to 4.5 mm**. The holes have closed ends,
  so a slightly long screw meets plastic before it meets the Pi.
- The four counterbored holes near the top and bottom edges are for the Pi. A
  mounting plate covering them must come off before the boards can.
- The back vents need an air gap; the model assumes 10 mm.

## 6. Assemble

1. Set the inserts, flush or slightly below the surface: four in the tub rim, six
   in the back from outside, four in the posts on the inside of `front`, two in
   `clamp` from its **flat** face (the side without the pockets), so the screws
   pull them in deeper.
2. Splay the switch legs and solder the wires **before** the switches go in the
   bar, so the iron doesn't melt it: SW1 = BCM 24 (pin 18), SW2 = BCM 23 (pin
   16), the other leg of each to GND. Use the PiCAN2 S1/S2 pads or low-profile
   leads; Dupont shells are tight under the LCD.
   Then glue the switches into their pockets with a little epoxy or gel
   superglue on the **underside of the body**. Thin superglue can creep inside and jam them.
   While it sets, screw the bar into `fit_buttons` so both actuators line up
   with their holes.
3. Fit the button bar **before the Pi**. Pass it in through the open front with
   the switch tips just below the pad, and lift it so both actuators come
   through their holes. Drive two M2.5×10 down from the top. Snug is enough.
4. Remove the two screws under the Pi. Drop the stack in with the DB9 in its
   notch, and screw it down from the back.
5. Screw the LCD to `front`, plug it in, and close with four M2.5×8. A tab on
   `front` fills the notch above the DB9.

**Before driving**, remember that the case hides the parking-brake switch,
which is also the backup brake. Check that the case and cables clear the
shifter and the passenger's knees, and don't mount in front of the passenger
knee airbag. Tie the OBD cable to the console so its weight isn't on the DB9.

## 7. If you change the numbers

- The Pi sits left of centre so its USB jacks pass the right-hand corner
  bosses on the way in. Don't raise `pi_x1` above 50.
- `under_pi` leaves room for the back inserts; don't go below 6.
- `pad_h` sets how far the actuators stick out: less pad, more actuator. Don't
  go below 3.0, or the switch bodies hit the top wall.
- The LCD PCB has about 1 mm of clearance top and bottom.
- SD card and USB ports are not reachable with the case shut.
- `post_w` only draws the car mock-up. It is a photo estimate.
