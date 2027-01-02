// =====================================================================
//  Devtronic CNC Controller V2 case — bottom, top and DIN-rail mount
//
//  Bottom: tray the board drops into (rests on a ledge, 2 mm standoff).
//          The long terminal side is open above the board; the end walls
//          follow the profile of the two terminal rows.
//  Top:    lid with posts that clamp the board at the back corners, and an
//          inner back wall and end walls that slide inside the bottom's walls.
//          Four M3 countersunk screws from underneath, through the bottom,
//          the board's four mounting holes and into the lid posts.
//  DIN:    the same print-in-place rail clip as the CL57T mount, screwed to
//          the case's back wall (the long side opposite the terminals)
//          with two M3 countersunk screws from inside the case into the
//          plate.  Fit the DIN mount to the empty bottom first, then the
//          board; the lid's inner back wall covers the screw heads.
//
//  Plugs:  TPU plugs for the two jumper windows (middle block and +V), flush
//          with the lid, held by friction.
//
//  Coordinates (assembled): X = board length, Y = board width (terminals
//  at -Y, back wall at +Y), Z = up from the bottom of the case.  The board
//  centre is at X = Y = 0.  Each part is output in its print orientation.
// =====================================================================

/* [Part] */
// Which part to output. "assembly" = all of them in place, for checking only.
part = "assembly"; // [assembly, bottom, top, din_mount, plug_middle, plug_v]

/* [Board version] */
// CNC Controller board version. From 2.4 the board is 0.5 mm wider on the
// screw-terminal side; only the bottom part changes (its front wall moves
// out). All other dimensions are those of the 2.0 board.
VERSION = 2.4; // [2.0, 2.4]

/* [Board] */
pcb_length = 120;
pcb_width = 66.4;
pcb_thickness = 1.6;
// Board mounting holes: inset from the board's ends
board_hole_inset = 3.8;
// Y of the two hole pairs: [back, front]
board_hole_y = [29.4, -6.5];

/* [Case] */
// Wall thickness
wall = 1.2;
// Gap between the board and the walls
fit_clearance = 0.2;
// Gap under the board (standoff height)
standoff = 2;
// Inside height, from the floor to the underside of the lid
// (0 = auto: the lid's top face flush with the top of the upper terminal row,
// see upper_terminal_height)
inner_height = 0;
// Width of the ledge the board rests on
ledge_width = 1.2;
// Extra thickness of the back wall (total = wall + back_wall; holds the
// countersunk DIN-mount screw heads)
back_wall = 0.8;
// Depth of the open terminal zone, from the outside of the front wall
terminal_zone = 13.8;
// The lid stops this far behind the terminal zone
lid_front_gap = 2.8;

/* [Upper terminal row] */
// The upper KF128 row sits on its own top PCB (upper_terminal_pos above the
// main board). Over that row the lid stops at a rib that stands on the top
// PCB, between the terminals' back face and the header pins.
// X span of the upper row (first to last pin, from the PCB)
upper_row_x = [-57.4, 29.3];
// Height of the terminal blocks above their PCB (KF128-2.54: 8.8); with
// inner_height = 0 the lid's top face is flush with them
upper_terminal_height = 8.8;
// Extra length past the end terminals
lid_terminal_clearance = 0.5;
// Stiffening rib standing on the top PCB
lid_rib = true;
// Gap between the terminals' back face and the rib
lid_rib_clearance = 0.4;
// Gap between the rib and the top PCB (0 = rib rests on it)
lid_rib_gap = 0;
// Y of the header pins under the top PCB (from the PCB) - the rib must stay in front of them
upper_header_y = -13.3;

/* [BlackPill] */
// WeAct BlackPill V3.1 on sockets, USB end toward the terminals.
// Position on the board (from the PCB): X of the module centre line, Y of pin 1 (5V)
blackpill_center_x = 42.1;
blackpill_pin1_y = -20.3;
// Height of the module's underside above the board (round-pin sockets;
// square-pin headers would be ~11)
blackpill_raise = 9.5;
blackpill_thickness = 1.5;
// From WeAct's STEP model (module coordinates: x from the USB end, y across,
// z from the module's top face)
bp_pin1_xy = [1.36, 10.39];          // pin 1 x, centre line y
bp_usb_y = [5.94, 14.88];            // USB-C receptacle width
bp_usb_x0 = 0.15;                    // USB-C receptacle front face
bp_usb_z = [0.05, 3.25];             // USB-C shell height (mouth centred at 1.65)
bp_buttons = [[15.16, 12.78], [15.16, 8.08]];   // NRST, BOOT0 plunger centres
bp_button_top = 2.51;                // plunger top above the module
button_labels = ["R", "B"];

/* [USB wall] */
// Closes the gap over the BlackPill's USB end, behind the lower terminals
usb_wall = true;
// USB-C opening as in the SmartPendant: a tight slot the plug's metal shell
// passes through, in a plate just in front of the receptacle, and a recess
// in the outer face for the plug's moulded head. Slots are stadium shaped.
// Slot through the plate (width, height)
usb_slot = [8.6, 2.7];
// Recess for the plug head (width, height)
usb_recess = [12.9, 7];
// Plate thickness at the slot, and its gap to the receptacle's front
usb_plate = 1.6;
usb_plate_gap = 0.5;
// Size of the plate around the recess (added to each side)
usb_plate_margin = 1.5;
// The side wall at the step sits in the slot between the last upper terminal
// and the BlackPill's board edge; clearance to each of them
side_wall_clearance = 0.15;
// Gap between the wall and the lower terminals' back face
usb_wall_clearance = 0.5;
// Gap between the wall's lower edge and the board
usb_wall_bottom_gap = 0.5;
// Outside radius of the corner between the USB wall and the +X inner end wall
// (0 = sharp); the inside is rounded concentrically with usb_corner_r - wall
usb_corner_r = 2.2;

/* [Top PCB] */
// The small PCB under the upper terminal row. The lid is cut away around its
// +X end (it sits on it there, like the rib).
// X of its +X end, and Y of its front edge (in front of the terminals, with labels)
top_pcb_x_end = 31.6;
top_pcb_front_y = -25.2;
// Clearance around it
top_pcb_clearance = 0.3;
// Y of its back edge (estimated from the header position: measure yours).
// The jumper chimney's side walls stop above the top PCB in front of this.
top_pcb_back_y = -11.8;

/* [Buttons] */
// Flexure buttons in the lid over NRST and BOOT0
buttons = true;
// Tongue width (0 = as wide as the button spacing allows, sharing one slot
// between them), length (toward the back), and the slot around the tongues
button_tongue = [0, 12];
button_slot = 0.6;
// Stem under the tongue tip, and the gap above the plunger
button_stem_d = 2.4;
button_gap = 0.2;
// Engraved R / B label depth on the lid (0 = none; try 0.4)
button_label_depth = 0;

/* [LED light pipes] */
// A tube from the lid down to each status LED holds a light guide (a piece of
// 1.75 mm natural/clear filament, trimmed flush with the lid after it is
// installed). The tube keeps out the light of the neighbouring LEDs.
led_pipes = true;
// Main board LEDs PWR, +12V, +5V, +3.3V: [X, Y] board coordinates (from the PCB)
board_leds = [[-45.0, 5.3], [-40.7, 5.3], [-36.4, 5.3], [-32.0, 5.3]];
// BlackPill LEDs: [x, y] module coordinates (from WeAct's STEP model)
bp_leds = [[41.76, 15.34], [41.76, 5.46]];
// Bore for the light guide (2.0 for 1.75 mm filament)
led_bore_d = 2.0;
// Skin left over the bores at the lid's top face (one 0.2 mm first layer keeps
// the surface clean; open it with a 2 mm drill). 0 = open through.
led_skin = 0.2;
// Join the main board's tubes into one block (stiffer, prints cleaner and
// blocks light better than separate tubes with thin gaps between them)
board_led_block = true;
// Tube wall (0.8 = two lines with a 0.4 mm nozzle)
led_pipe_wall = 0.8;
// Tube's lower end above the main board (clears the LEDs and resistors)
board_led_gap = 1.5;
// Tube's lower end above the BlackPill's top face (clears the KEY button frame
// and the crystal next to its LEDs, 1.71 mm tall)
bp_led_gap = 2.0;

/* [Jumper windows] */
// Chimneys through the lid to the jumpers that may be changed in use: the
// middle block (open over the block and its silkscreen labels) and the +V
// selector (a finger well as long as the pin column: over the red INPUT TO
// +12V jumpers it has a floor with the jumper's edge, on the other side it
// is open down to the board and shows the +12V / +5V silkscreen).
// The SWD/5th-axis and INPUT TO +12V jumpers stay inside.
// Window over the middle block
jw_middle_window = true;
// Window over the +V selector
jw_v_window = true;
// Chimney wall thickness
jw_wall = 1.6;
// Lower edge of the chimney walls above the board (clears SMD parts)
jw_bottom_gap = 2.5;
// Middle block window: X from, X to, front Y, back Y (board coordinates, from
// the PCB). Its front wall fits in the 0.8 mm strip between the top PCB's
// soldered header pins (row at Y -13.5, pads to -12.6) and the COOLANT /
// SPINDLE silkscreen (from -11.6), so the pins are hidden and the labels show.
jw_middle = [-22.6, 9.6, -11.8, 3.8];
// Thickness of that front wall (0.8 = two lines with a 0.4 mm nozzle)
jw_middle_front_wall = 0.8;
// +V selector: X of its pin column and Y of the middle pin (+V)
jw_v_pin = [-36.3, -2.1];
// +V finger well, inside: [X from, X to, Y from, Y to] (Y = along the pins);
// on the open side it takes in only the +12V / +5V silkscreen
jw_v_well = [-42.3, -33.2, -6.3, 2.1];
// Floor over the red jumpers' side: top face above the board, thickness, and
// its edge's X distance from the +V pins (just clear of the jumper)
jw_v_floor = [10.3, 1.2, 1.6];
// Red INPUT TO +12V jumpers (standard, 8.5 mm above the board):
// [X from, X to, Y from, Y to, top above the board], and the clearance the
// well's walls keep from them
jw_red = [-42.8, -37.6, -6.0, 1.8, 8.5];
jw_red_clearance = 1.0;
assert(jw_v_floor[0] - jw_v_floor[1] > jw_red[4] + 0.3,
       "+V well floor sits on the red jumpers: raise jw_v_floor.");
// Engraved labels left of the window, at the back and front pins, and their
// depth (0 = none; try 0.4)
jw_v_labels = ["+12V", "+5V"];
jw_v_label_depth = 0;
// Seat for a TPU plug flush with the lid's top face: the opening is wider by
// the lip at the top, for this depth, then narrows to the window at 45 degrees
// (a lip that prints without support): [straight depth, lip width].
// The plug is then straight depth + lip width thick. Lip width 0 = no seat.
jw_plug_seat = [1.0, 1.0];
// Corner radius of the windows and plugs (the seat's is larger by the lip width)
jw_corner_r = 1.5;
// Minimum wall around the seat (1.6 = same as the chimney walls; at the middle
// window's front it then also closes the gap to the rib)
jw_seat_wall = 1.6;

/* [Jumper plugs (TPU)] */
// Gap around the plug's flush top, per side
plug_gap = 0.25;
// Skirt size against the window, per side: 0 = same size, + = tighter,
// - = looser (too tight makes the top bow in)
plug_grip = 0;
// Chamfer on the top edge (room for the squashed first layer)
plug_edge_chamfer = 0.3;
// Skirt wall thickness
plug_skirt_wall = 1.2;
// Skirt length below the lip: [middle, +V] (the +V one must stay short, it
// passes over the yellow jumper)
plug_skirt = [4.0, 1.5];
// Thickness of the plug's top
plug_top = 2.4;
// Notches in the two X ends to lift the plug out: [width, depth] (depth 0 = none)
plug_notch = [6, 0.8];

// Front wall above the board is removed except this much at each end [-X, +X]
front_wall_keep = [1.3, 2.3];

/* [Terminal end walls] */
// One terminal block seen from the end: [Y, Z] points from its front-bottom corner
terminal_profile = [[0, 0], [0, 5.4], [0.8, 5.4], [1.6, 8.4], [4.4, 8.4], [6.4, 3.2], [6.4, 0]];
// Lower terminal row: [Y from the inside of the front wall, Z above the board]
lower_terminal_pos = [2, 0];
// Upper terminal row (on pin headers): [Y from the inside of the front wall, Z above the board]
upper_terminal_pos = [11, 11];
// Block between the rows: [Y start from the inside of the front wall, length, height above the board]
terminal_block = [6.4, 11, 11];

/* [Board screws] */
// Standoff / lid post diameter: [back pair, front pair]
// (front posts are slimmer to clear the controller module)
post_d = [7.8, 6.5];
// Screw hole through the bottom standoff (M3)
board_screw_hole_d = 3;
// Hole in the lid post (2.8 = M3 thread into plastic)
post_hole_d = 2.8;
// Countersink under the bottom for M3 countersunk screws (90 degrees)
board_screw_head_d = 6;
// Extra recess so the head sits below the floor surface
board_screw_head_recess = 0.6;

/* [Lid walls] */
// Depth of the lid's inner back and end walls below the lid
// 0 = same as the rib (down to the top PCB's level)
lid_wall_depth = 0;

/* [Lid end-wall relief] */
// End whose lid end wall is cut back near the board (-1 = -X end, 1 = +X end)
relief_end = -1; // [-1, 1]
// Cut-backs: [up to board Y, height above the board that is removed]
lid_wall_relief = [[26.2, 6.8], [-12.8, 10.8]];

/* [DIN mount screws] */
// M3 countersunk screws from inside the case, through the back wall into the plate
// Distance between the two screws along the case
mount_screw_spacing = 92;
// Clearance hole and countersink in the back wall (head flush with the inside face)
mount_screw_hole_d = 3.4;
mount_screw_head_d = 6.5;
countersink_angle = 90;
// Hole in the DIN plate (2.8 = M3 thread into plastic, ~4.0 for a heat-set insert)
plate_screw_hole_d = 2.8;

/* [DIN rail] */
// Rail width (TS35 = 35)
rail_width = 35;
// How far the sliding jaw is pushed back when clipped on (spring preload)
preload = 3.1;
// Rail centre relative to plate centre, along X
rail_offset = 0;

/* [Plate] */
// The plate covers the case's back face: case length x full case height
plate_thickness = 4.8;
// Chamfer on all outer plate edges
edge_chamfer = 0.8;

/* [Fixed jaw] */
// How far the jaws hang below the plate
fixed_jaw_depth = 3.3;
// Length of the fixed jaw along X
fixed_jaw_length = 8.5;
// How far the lip sticks out past the rail edge recess
fixed_lip = 1.0;
// Height of the vertical recess the rail flange sits in
fixed_recess_height = 0.8;
// Height of the flat lip face
fixed_lip_face = 1.0;
// Chamfer on the bottom edges of the fixed jaw
jaw_bottom_chamfer = 0.5;
// Plan-view corner radius of the fixed jaw
fixed_jaw_corner_r = 1.0;

/* [Sliding jaw] */
moving_jaw_depth = 3.2;
moving_jaw_length = 9.2;
// Lip overhang (also the lead-in chamfer width)
moving_lip = 1.5;
// Height of the lead-in chamfer
moving_lip_chamfer_h = 1.6;

/* [Slider & spring] */
// Width (Y) of the slot the slider and spring sit in
window_width = 19.3;
// Total slider length along X (jaw included)
slider_length = 15.0;
// Free travel behind the slider (must exceed preload + lip to fit the rail)
slider_travel = 7.8;
// Gap between the slider underside and the plate underside
slider_lift = 0.7;
// Plan-view corner radius of the slider
slider_corner_r = 1.5;
// The spring fills the space between the slider and the frame in front of
// the fixed jaw: as many legs as fit, leftover space widens the gaps.
// Width of each spring leg (thinner = softer and less strain)
leg_width = 2.4;
// Minimum gap between spring legs (also sets the inner radius of the bends)
min_slot_width = 1.5;
// Frame material left between the spring and the fixed jaw lip
spring_end_wall = 0.7;
// Gap between moving parts and the frame (slider sides and spring).
// The teeth shift inward with the slider by the same amount.
clearance = 0.5;

/* [Guide grooves] */
// The groove is cut into the frame walls. Each tooth has exactly the
// groove's shape and moves inward with the slider by `clearance`.
// Groove depth into the side walls (bigger = stronger lock)
groove_depth = 1.5;
// Height of the flat bottom of the groove
groove_flat = 0.5;
// Flank angle from vertical (<= 45 prints without support; smaller = taller groove)
groove_angle = 45; // [20:1:60]
// Tooth length along the slider. 0 = full slider length (v05 original: 9.3)
key_length = 0;
// Tooth start from the slider's back end, used when key_length > 0 (v05: 6.9)
key_start = 6.9;

/* [Lightening cutouts] */
lightening_cutouts = true;
cutout_width = 17.9;
// Distance from each plate end to the outer edge of its cutout
cutout_end_margin = 13;
// Web left between the slider window and the cutout on that side
cutout_web = 3.8;
// Corner chamfer on the inner corners of the cutouts
cutout_corner = 1.6;

/* [Quality] */
$fn = 64;

// ---------------------------------------------------------------------
//  Derived layout (all X positions)
// ---------------------------------------------------------------------
eps = 0.01;
T   = plate_thickness;
W2  = window_width / 2;                 // half window width
M2  = W2 - clearance;                   // half width of moving parts

fixed_recess_x  = rail_offset + rail_width / 2;
fixed_lip_x     = fixed_recess_x - fixed_lip;
fixed_jaw_end   = fixed_lip_x + fixed_jaw_length;

moving_recess_x = rail_offset - rail_width / 2 + preload;
moving_lip_x    = moving_recess_x + moving_lip;
slider_left     = moving_lip_x - moving_jaw_length;
slider_right    = slider_left + slider_length;
window_left     = slider_left - slider_travel;

// Spring: fill from the slider's front end to the frame wall before the fixed jaw.
// Layout: (spring_legs + 1) pitches minus one leg width = available span.
window_right = fixed_lip_x - spring_end_wall;
spring_span  = window_right - slider_right;
spring_legs  = floor((spring_span + leg_width) / (leg_width + min_slot_width) + 1e-6) - 1;
pitch        = (spring_span + leg_width) / (spring_legs + 1);
slot_width   = pitch - leg_width;                      // actual gap, >= min_slot_width
bend_R       = leg_width + slot_width / 2;             // outer radius of a U-bend

// ---- case ----
case_in_x    = pcb_length / 2 + fit_clearance;       // inside half-length
case_in_y    = pcb_width / 2 + fit_clearance;        // inside half-width
case_out_x   = case_in_x + wall;
case_out_y   = case_in_y + wall;                     // front outer face at -case_out_y
// board version 2.4+: the board is this much wider at the front (terminal side)
pcb_front_extra = VERSION >= 2.4 ? 0.5 : 0;
bottom_in_y  = case_in_y + pcb_front_extra;          // bottom's front inner face at -bottom_in_y
bottom_out_y = case_out_y + pcb_front_extra;         // bottom's front outer face at -bottom_out_y
back_y       = case_out_y + back_wall;               // back outer face
board_z      = wall + standoff;                      // underside of the board
board_top    = board_z + pcb_thickness;
upper_term_top = board_top + upper_terminal_pos[1] + upper_terminal_height;
inner_h      = inner_height > 0 ? inner_height : upper_term_top - 2 * wall;
bottom_h     = wall + inner_h;                       // top edge of the bottom part
case_h       = bottom_h + wall;                      // with the lid
// board holes: [x, y, post diameter]
board_holes  = [for (i = [0 : 1]) for (sx = [-1, 1])
                    [sx * (pcb_length / 2 - board_hole_inset), board_hole_y[i], post_d[i]]];
back_thickness = wall + back_wall;

// ---- DIN plate: covers the whole back face ----
plate_length = 2 * case_out_x;
plate_width  = case_h;
// Plate Y = case Z - case_h / 2; the screws sit on the plate centre line (so the
// mount can be turned 180 degrees), in the bottom's back wall
mount_screw_z = case_h / 2;
mount_screw_plate_y = 0;

// Groove heights, centred on the slider thickness
groove_rise   = groove_depth / tan(groove_angle);   // height of each sloped flank
groove_height = groove_flat + 2 * groove_rise;
groove_zc     = (slider_lift + T) / 2;
groove_z = [groove_zc - groove_height / 2, groove_zc - groove_flat / 2,
            groove_zc + groove_flat / 2,   groove_zc + groove_height / 2];
side_wall = plate_width / 2 - W2;

// Tooth extent along X. Full length skips the rounded back corners of the slider.
key_x0 = key_length > 0 ? slider_left + key_start : slider_left + slider_corner_r;
key_x1 = key_length > 0 ? key_x0 + key_length    : slider_right;
// Groove runs from the back of the travel to just past the tooth's front end,
// leaving `clearance` so the tooth doesn't fuse to the groove end when printed
groove_x1 = max(key_x1, slider_right) + clearance;                    // frame wall beside the slider

assert(groove_z[0] >= slider_lift + 0.2 && groove_z[3] <= T - 0.2,
       "Groove is taller than the slider: reduce groove_depth/groove_flat or raise groove_angle.");
// the edge chamfer only touches the plate corners, not the wall behind the groove
assert(groove_depth + 1.0 <= side_wall,
       "Groove is too deep for the side wall next to the slider.");
// How far each tooth actually reaches past the frame wall face
tooth_engagement = groove_depth - clearance;
if (tooth_engagement < 0.3)
    echo(str("WARNING: teeth reach only ", tooth_engagement,
             " mm into the grooves: increase groove_depth or reduce clearance."));

assert(key_x1 <= slider_right + eps, "Tooth runs past the front of the slider.");
assert(slider_length >= moving_jaw_length + 2,
       "Slider is too short: it must be at least moving_jaw_length + 2 mm.");
assert(spring_legs >= 1,
       "No room for a spring leg: shorten the slider, or reduce leg_width/min_slot_width.");
assert(slider_travel > preload + moving_lip,
       "Not enough slider travel to open the jaw over the rail.");
assert(-plate_length / 2 + 3 < window_left && fixed_jaw_end < plate_length / 2 - 3,
       "Plate is too short for the clip mechanism. The case is too short for the clip.");
// Depth of the head seat
countersink_depth = (mount_screw_head_d - mount_screw_hole_d) / 2 / tan(countersink_angle / 2);
// keep-out radius around each screw in the plate (thread needs plastic around it)
mount_head_r = plate_screw_hole_d / 2 + 1.5;
assert(-mount_screw_spacing / 2 + mount_head_r < window_left - 1
       && mount_screw_spacing / 2 - mount_head_r > fixed_jaw_end + 1,
       "DIN-mount screws collide with the clip: increase mount_screw_spacing.");
assert(mount_screw_spacing / 2 + mount_head_r < plate_length / 2 - 1,
       "DIN-mount screws are too close to the plate ends.");
assert(countersink_depth <= back_thickness - 0.3,
       "Back wall too thin for the countersunk heads: increase back_wall.");
assert(mount_screw_spacing / 2 + mount_screw_head_d / 2 + 0.5
       < pcb_length / 2 - board_hole_inset - post_d[0] / 2,
       "DIN-mount screw heads collide with the lid's back posts: reduce mount_screw_spacing.");
// lid front edge and the notch over the upper terminal row
lid_y0       = -case_out_y + terminal_zone + lid_front_gap;
// the lid's inner lip reaches forward to the front of the upper terminal row's profile
lid_end_y0   = -case_in_y + upper_terminal_pos[0];
// back face of the upper terminals (end-wall profile) and the rib just behind it
upper_term_back = -case_in_y + upper_terminal_pos[0] + max([for (p = terminal_profile) p.x]);
lid_rib_y    = upper_term_back + lid_rib_clearance;      // rib front face = lid edge
top_pcb_z    = board_top + upper_terminal_pos[1];       // top PCB's upper surface
lid_notch_y  = lid_rib_y;
lid_notch_x  = [upper_row_x[0] - 1.27 - lid_terminal_clearance,     // half a pitch past the end pins
                upper_row_x[1] + 1.27 + lid_terminal_clearance];
assert(lid_notch_y < board_hole_y[1] - post_d[1] / 2 - 0.3,
       "Lid notch over the upper terminals reaches the front lid posts.");

// stiffening rib: front face just behind the upper terminals
lid_wall_d = lid_wall_depth > 0 ? lid_wall_depth : bottom_h - top_pcb_z;
// back corners of the lid lips: centred on the back posts, touching both walls
lid_corner_c = [pcb_length / 2 - board_hole_inset, board_hole_y[0]];
lid_corner_r = min(case_in_x - lid_corner_c.x, case_in_y - lid_corner_c.y);
assert(!lid_rib || lid_rib_y + wall < upper_header_y - 0.5,
       "Lid rib reaches the header pins on the top PCB.");

// BlackPill: module coordinates -> case coordinates
function bp(xm, ym) = [blackpill_center_x + (bp_pin1_xy[1] - ym),
                       blackpill_pin1_y + (xm - bp_pin1_xy[0])];
bp_top_z = board_top + blackpill_raise + blackpill_thickness;   // module top face
// jumper window openings (inside of the chimneys): [X from, X to, Y from, Y to]
jw_open_list = concat(jw_middle_window ? [[jw_middle[0], jw_middle[1], jw_middle[2], jw_middle[3]]] : [],
                      jw_v_window ? [jw_v_well] : []);
// light pipes: [x, y, z of the tube's lower end]
led_pipe_list = concat([for (l = board_leds) [l.x, l.y, board_top + board_led_gap]],
                       [for (b = bp_leds) let (p = bp(b.x, b.y)) [p.x, p.y, bp_top_z + bp_led_gap]]);
usb_center = [bp(0, (bp_usb_y[0] + bp_usb_y[1]) / 2).x,
              bp_top_z + (bp_usb_z[0] + bp_usb_z[1]) / 2];
// USB wall: just behind the lower terminals, from the end of the notch to the +X end
lower_term_back = -case_in_y + lower_terminal_pos[0] + max([for (p = terminal_profile) p.x]);
usb_wall_y   = lower_term_back + usb_wall_clearance;
// side wall at the step: fills the slot between the last upper terminal and
// the BlackPill's board edge; the USB wall, lid extension, rib and lid notch
// all start/end on its faces
side_x0      = upper_row_x[1] + 1.27 + side_wall_clearance;
side_x1      = bp(0, 20.78).x - side_wall_clearance;
assert(!(usb_wall && lid_rib) || side_x1 - side_x0 >= 0.8,
       "Side wall at the step would be thinner than 0.8 mm: reduce side_wall_clearance.");
usb_wall_x0  = lid_rib ? side_x0 : lid_notch_x[1];
assert(!usb_wall || usb_wall_y + wall < bp(0, 0).y - 0.5,
       "USB wall collides with the BlackPill's USB end.");
usb_front_y  = bp(bp_usb_x0, 0).y;                            // receptacle front face
usb_plate_y1 = usb_front_y - usb_plate_gap;                    // plate inner face
usb_plate_y0 = usb_plate_y1 - usb_plate;                       // recess bottom
assert(!usb_wall || usb_plate_y0 >= usb_wall_y,
       "USB plate would stick out of the wall: reduce usb_plate or usb_plate_gap.");
assert(!usb_wall || usb_plate_y1 < bp(0, 0).y - 0.1,
       "USB plate touches the BlackPill's board edge.");
assert(!usb_wall || usb_center[1] - usb_recess[1] / 2 - usb_plate_margin > board_top + usb_wall_bottom_gap + 1,
       "USB recess reaches below the wall.");
// buttons
button_pos = [for (b = bp_buttons) bp(b.x, b.y)];
button_stem_len = bottom_h - (bp_top_z + bp_button_top + button_gap);
// tongue width: as wide as the button spacing allows unless set
button_spacing = len(button_pos) > 1 ? abs(button_pos[1].x - button_pos[0].x) : 1e9;
button_tw = button_tongue[0] > 0 ? button_tongue[0] : button_spacing - button_slot;
function button_tip(b) = b.y - button_stem_d / 2 - 0.5;      // tongue's free end
assert(!buttons || button_tw + button_slot <= button_spacing + 0.001,
       "Button tongues overlap: reduce button_tongue[0].");
assert(!buttons || button_stem_len > 0, "BlackPill buttons are too close to the lid.");
// suggested screw: back wall + most of the plate, rounded down to a standard length
mount_screw_len = floor(back_thickness + T - 0.5);
assert(bend_R * 2 < 2 * M2,
       "Spring bends do not fit in the window width.");

// ---------------------------------------------------------------------
//  Helpers
// ---------------------------------------------------------------------
module chamfered_rect(size, c)
{
    // centred rectangle with 45° chamfered corners
    offset(delta = c, chamfer = true)
        square([size.x - 2 * c, size.y - 2 * c], center = true);
}

module rounded_rect(x0, x1, y0, y1, r)
{
    translate([x0 + r, y0 + r])
        offset(r = r) square([x1 - x0 - 2 * r, y1 - y0 - 2 * r]);
}

// ---------------------------------------------------------------------
//  Frame
// ---------------------------------------------------------------------
module plate_outline(inset = 0)
{
    chamfered_rect([plate_length - 2 * inset, plate_width - 2 * inset], edge_chamfer);
}

module plate_body()
{
    c = edge_chamfer;
    hull()
    {
        linear_extrude(eps) plate_outline(c);
        translate([0, 0, c]) linear_extrude(T - 2 * c) plate_outline(0);
        translate([0, 0, T - eps]) linear_extrude(eps) plate_outline(c);
    }
}

module fixed_jaw()
{
    d  = fixed_jaw_depth;
    b  = jaw_bottom_chamfer;
    x0 = fixed_lip_x;
    x1 = fixed_jaw_end;
    r_ch = fixed_lip; // 45° lead-in from lip face to recess
    profile = [
        [fixed_recess_x, eps],
        [fixed_recess_x, -fixed_recess_height],
        [x0, -fixed_recess_height - r_ch],
        [x0, -fixed_recess_height - r_ch - fixed_lip_face],
        [x0 + b, -d],
        [x1 - b, -d],
        [x1, -d + b],
        [x1, eps],
    ];
    intersection()
    {
        rotate([90, 0, 0])
            linear_extrude(plate_width + 2, center = true) polygon(profile);
        translate([0, 0, -d - 1]) linear_extrude(d + 2) intersection()
        {
            rounded_rect(x0 - 1, x1, -plate_width / 2, plate_width / 2, fixed_jaw_corner_r);
            plate_outline(0);
        }
    }
}

module groove_profile()
{
    // Trapezoid groove in the (Y,Z) plane on the +Y window wall.
    // Extends into the window past the slider side (M2) so the tooth, an
    // inset copy of this shape, always stays attached to the slider body
    // whatever the clearance.
    inner = M2 - 1;
    polygon([
        [inner,             groove_z[0]],
        [W2,                groove_z[0]],
        [W2 + groove_depth, groove_z[1]],
        [W2 + groove_depth, groove_z[2]],
        [W2,                groove_z[3]],
        [inner,             groove_z[3]],
    ]);
}

module tooth_profile()
{
    // Same shape as the groove, shifted inward with the slider side
    translate([-clearance, 0]) groove_profile();
}

module window_cut()
{
    translate([0, 0, -1]) linear_extrude(T + 2)
        translate([window_left, -W2]) square([window_right - window_left, window_width]);
    // guide grooves along the slider part of the window
    for (s = [1, -1]) mirror([0, s < 0 ? 1 : 0, 0])
        translate([window_left, 0, 0]) rotate([90, 0, 90])
            linear_extrude(groove_x1 - window_left) groove_profile();
}

module cutout_shape(x0, x1, inner_left)
{
    // inner_left: chamfer the corners on the low-X side
    h = cutout_width / 2;
    c = cutout_corner;
    if (x1 - x0 > 2 * c)
        polygon(inner_left
            ? [[x0 + c, -h], [x1, -h], [x1, h], [x0 + c, h], [x0, h - c], [x0, -h + c]]
            : [[x0, -h], [x1 - c, -h], [x1, -h + c], [x1, h - c], [x1 - c, h], [x0, h]]);
}

module cutouts()
{
    if (lightening_cutouts) translate([0, 0, -1]) linear_extrude(T + 2)
    {
        cutout_shape(max(-plate_length / 2 + cutout_end_margin,
                         -mount_screw_spacing / 2 + mount_head_r + cutout_web),
                     window_left - cutout_web, false);
        cutout_shape(fixed_jaw_end - 0.3,
                     min(plate_length / 2 - cutout_end_margin,
                         mount_screw_spacing / 2 - mount_head_r - cutout_web), true);
    }
}

module holes()
{
    // threaded holes for the screws coming from inside the case
    for (x = [-mount_screw_spacing / 2, mount_screw_spacing / 2])
        translate([x, mount_screw_plate_y, -1]) cylinder(d = plate_screw_hole_d, h = T + 2);
}

module frame()
{
    difference()
    {
        union()
        {
            plate_body();
            fixed_jaw();
        }
        window_cut();
        holes();
        cutouts();
    }
}

// ---------------------------------------------------------------------
//  Moving parts: slider + sliding jaw + spring
// ---------------------------------------------------------------------
module slider()
{
    z0 = slider_lift;
    // body
    translate([0, 0, z0]) linear_extrude(T - z0)
        intersection()
        {
            rounded_rect(slider_left, slider_right + slider_corner_r, -M2, M2, slider_corner_r);
            translate([slider_left - 1, -M2]) square([slider_right - slider_left + 1, 2 * M2]);
        }
    // guide keys
    for (s = [0, 1]) mirror([0, s, 0])
        translate([key_x0, 0, 0]) rotate([90, 0, 90])
            linear_extrude(key_x1 - key_x0) tooth_profile();
    // sliding jaw
    d = moving_jaw_depth;
    profile = [
        [slider_left, z0 + eps],
        [moving_recess_x, z0 + eps],
        [moving_recess_x, 0],
        [moving_lip_x, -moving_lip_chamfer_h],
        [moving_lip_x, -d],
        [slider_left, -d],
    ];
    intersection()
    {
        rotate([90, 0, 0]) linear_extrude(2 * M2, center = true) polygon(profile);
        translate([0, 0, -d - 1]) linear_extrude(d + z0 + 2)
            rounded_rect(slider_left, moving_lip_x + slider_corner_r, -M2, M2, slider_corner_r);
    }
}

module half_ring(r_out, r_in, up)
{
    difference()
    {
        circle(r = r_out);
        circle(r = r_in);
        translate([-r_out - 1, up ? -2 * r_out - 2 : 0]) square([2 * r_out + 2, 2 * r_out + 2]);
    }
}

module spring_2d()
{
    y_top = M2 - bend_R;      // centre of top bends
    y_bot = -M2 + bend_R;     // centre of bottom bends
    // virtual leg 0 = slider end, virtual leg n+1 = frame wall
    function leg_x0(i) = slider_right - leg_width + i * pitch;
    // straight legs
    for (i = [1 : spring_legs])
        translate([leg_x0(i), y_bot]) square([leg_width, y_top - y_bot]);
    // U-bends: slider->leg1 at the bottom, then alternating
    for (i = [0 : spring_legs])
    {
        cx = leg_x0(i) + leg_width + slot_width / 2;
        top = (i % 2 == 1);
        translate([cx, top ? y_top : y_bot])
            half_ring(bend_R, slot_width / 2, top);
    }
    // tie the last bend into the frame wall
    translate([window_right - eps, top_last() ? y_top : -M2])
        square([leg_width / 2, top_last() ? M2 - y_top : y_bot + M2]);
    function top_last() = (spring_legs % 2 == 1);
}

module spring()
{
    translate([0, 0, slider_lift]) linear_extrude(T - slider_lift) spring_2d();
}

module moving_parts()
{
    slider();
    spring();
}

// ---------------------------------------------------------------------
//  Assembly
// ---------------------------------------------------------------------
module mount()
{
    frame();
    moving_parts();
}

// ---------------------------------------------------------------------
//  Case: bottom
// ---------------------------------------------------------------------
module terminal_end_wall()
{
    // End-wall infill following the two terminal rows, drawn in (Y, Z)
    y0 = -case_in_y;                      // inside of the front wall
    translate([y0 + lower_terminal_pos[0], board_top + lower_terminal_pos[1]])
        polygon(terminal_profile);
    translate([y0 + upper_terminal_pos[0], board_top + upper_terminal_pos[1]])
        polygon(terminal_profile);
    translate([y0 + terminal_block[0], board_top])
        square([terminal_block[1], terminal_block[2]]);
}

module stadium(size)
{
    // rounded slot, width x height, centred
    hull() for (sx = [-1, 1])
        translate([sx * (size[0] - size[1]) / 2, 0]) circle(d = size[1]);
}

module countersunk_from_below(hole_d, head_d, recess, h)
{
    // countersunk screw going up; the head sits `recess` below the floor surface
    translate([0, 0, -1]) cylinder(d = hole_d, h = h + 2);
    translate([0, 0, -1]) cylinder(d = head_d, h = recess + 1);
    translate([0, 0, recess - eps])
        cylinder(d1 = head_d, d2 = hole_d, h = (head_d - hole_d) / 2 + eps);
}

// The bottom's end wall seen from the side (Y, Z): terminal profile in the
// terminal zone, full height behind it
module bottom_end_wall_profile()
{
    intersection()
    {
        terminal_end_wall();
        translate([-case_out_y - 1, 0]) square([2 * back_y, bottom_h]);
    }
    translate([-case_out_y + terminal_zone, 0])
        square([back_y + case_out_y, bottom_h]);
}

module bottom()
{
    difference()
    {
        union()
        {
            difference()
            {
                translate([-case_out_x, -bottom_out_y, 0])
                    cube([2 * case_out_x, bottom_out_y + back_y, bottom_h]);
                // pocket the board drops into
                translate([-case_in_x, -bottom_in_y, board_z])
                    cube([2 * case_in_x, bottom_in_y + case_in_y, bottom_h]);
                // space under the board, inside the ledge (the ledge stays where
                // the 2.0 board needs it, so a 2.0 board also fits the 2.4 bottom)
                translate([-(pcb_length / 2 - ledge_width), -(pcb_width / 2 - ledge_width), wall])
                    cube([pcb_length - 2 * ledge_width, pcb_width - 2 * ledge_width, bottom_h]);
                // front wall open above the board
                translate([-pcb_length / 2 + front_wall_keep[0], -bottom_out_y - 1, board_top])
                    cube([pcb_length - front_wall_keep[0] - front_wall_keep[1], bottom_out_y, bottom_h]);
                // terminal zone: end walls removed here, replaced by the profile below
                translate([-case_out_x - 1, -bottom_out_y - 1, board_top])
                    cube([2 * case_out_x + 2, terminal_zone + pcb_front_extra + 1, bottom_h]);
            }
            // end walls shaped around the terminal rows (up to the bottom's
            // top edge; anything higher belongs to the lid)
            for (sx = [-1, 1])
                translate([sx > 0 ? case_in_x : -case_out_x, 0, 0])
                    rotate([90, 0, 90]) linear_extrude(wall) intersection()
                    {
                        terminal_end_wall();
                        translate([-case_out_y - 1, 0]) square([2 * back_y, bottom_h]);
                    }
            // USB end (+X): no upper terminals there, so the end wall is full
            // height from the lid's USB wall backward (flush with its front face)
            if (usb_wall)
                translate([case_in_x, usb_wall_y, board_top - eps])
                    cube([wall, -case_out_y + terminal_zone - usb_wall_y + eps, bottom_h - board_top + eps]);
            // standoffs under the board holes
            for (h = board_holes)
                translate([h.x, h.y, 0]) cylinder(d = h[2], h = board_z);
        }
        // board screws (countersunk, from underneath)
        for (h = board_holes)
            translate([h.x, h.y, 0])
                countersunk_from_below(board_screw_hole_d, board_screw_head_d,
                                       board_screw_head_recess, board_z);
        // DIN-mount screws: clearance hole, countersunk on the inside face
        for (sx = [-1, 1])
            translate([sx * mount_screw_spacing / 2, case_in_y, mount_screw_z])
                rotate([-90, 0, 0])
                {
                    translate([0, 0, -1]) cylinder(d = mount_screw_hole_d, h = back_thickness + 2);
                    translate([0, 0, -1]) cylinder(
                        d1 = mount_screw_head_d + 2 * tan(countersink_angle / 2),
                        d2 = mount_screw_hole_d, h = countersink_depth + 1);
                }
    }
}

// ---------------------------------------------------------------------
//  Case: top (modelled in its assembled position)
// ---------------------------------------------------------------------
// Lid lips seen from above: back wall plus the two end walls from y0 to
// the back, `wall` thick, with the back corners rounded about the back posts
module lid_lip_outline(y0)
{
    module frame(inset, yf)
    {
        hull()
            for (sx = [-1, 1])
            {
                translate([sx * (case_in_x - inset) - (sx > 0 ? eps : 0), yf])
                    square(eps);
                translate([sx * lid_corner_c.x, lid_corner_c.y])
                    circle(r = lid_corner_r - inset);
            }
    }
    difference()
    {
        frame(0, y0);
        frame(wall, y0 - 1);
    }
}

module top()
{
    wall_y0 = -case_in_y + terminal_zone;
    difference()
    {
        union()
        {
            // lid
            translate([-case_out_x, lid_y0, bottom_h])
                cube([2 * case_out_x, back_y - lid_y0, wall]);
            // posts clamping the board
            for (h = board_holes)
                translate([h.x, h.y, board_top])
                    cylinder(d = h[2], h = bottom_h - board_top + eps);
            // tabs extending the lid forward at both ends, from the inner end
            // wall out to the outer edge, flush with the front of the bottom's
            // full-height end wall
            tab_y0 = -case_out_y + terminal_zone;
            if (tab_y0 < lid_y0)
                for (sx = [-1, 1])
                    translate([sx > 0 ? case_in_x - wall : -case_out_x, tab_y0, bottom_h])
                        cube([case_out_x - case_in_x + wall, lid_y0 - tab_y0 + eps, wall]);
            // part of the terminal end-wall profile above the bottom's top
            // edge (when the lid is flush with the terminals): carried by the
            // lid ends so the outside keeps the terminal profile
            for (sx = [-1, 1])
                translate([sx > 0 ? case_in_x - wall : -case_out_x, 0, 0])
                    rotate([90, 0, 90]) linear_extrude(case_out_x - case_in_x + wall)
                        intersection()
                        {
                            terminal_end_wall();
                            translate([-case_out_y - 1, bottom_h])
                                square([lid_y0 + case_out_y + 1 + eps, case_h]);
                        }
            // inner lip (lock) carried forward along the bottom's end wall,
            // following the wall's stepped front edge over the lip's depth
            // (the USB end is closed by the USB wall instead)
            for (sx = [-1, 1])
                if (!(usb_wall && sx > 0))
                    translate([sx > 0 ? case_in_x - wall : -case_in_x, 0, 0])
                        rotate([90, 0, 90]) linear_extrude(wall) intersection()
                        {
                            bottom_end_wall_profile();
                            translate([lid_end_y0 - 1, bottom_h - lid_wall_d])
                                square([max(wall_y0, lid_y0) - lid_end_y0 + 1 + eps, lid_wall_d + eps]);
                        }
            // over the BlackPill end: lid extended forward to the USB wall,
            // and the wall itself down to just above the board
            if (usb_wall)
            {
                translate([usb_wall_x0, usb_wall_y, bottom_h])
                    cube([case_out_x - usb_wall_x0, lid_y0 - usb_wall_y + eps, wall]);
                difference()
                {
                    union()
                    {
                        translate([usb_wall_x0, usb_wall_y, board_top + usb_wall_bottom_gap])
                            cube([case_in_x - usb_wall_x0, wall, bottom_h - board_top - usb_wall_bottom_gap + eps]);
                        // plate behind the wall, up to the lid (no overhang when printed)
                        pw = usb_recess[0] + 2 * usb_plate_margin;
                        pz = usb_center[1] - usb_recess[1] / 2 - usb_plate_margin;
                        translate([usb_center[0] - pw / 2, usb_wall_y, pz])
                            cube([pw, usb_plate_y1 - usb_wall_y, bottom_h - pz + eps]);
                    }
                    // recess for the plug head, from the outer face to the plate
                    translate([usb_center[0], usb_wall_y - 1, usb_center[1]])
                        rotate([-90, 0, 0]) linear_extrude(usb_plate_y0 - usb_wall_y + 1)
                            stadium(usb_recess);
                    // tight slot for the plug shell through the plate
                    translate([usb_center[0], usb_wall_y - 1, usb_center[1]])
                        rotate([-90, 0, 0]) linear_extrude(usb_plate_y1 - usb_wall_y + 2)
                            stadium(usb_slot);
                }
            }
            // stiffening rib standing on the top PCB, behind the upper terminals,
            // from the -X end wall to the side wall at the step
            if (lid_rib)
                translate([-case_in_x, lid_rib_y, top_pcb_z + lid_rib_gap])
                    cube([(usb_wall ? side_x1 : lid_notch_x[1]) + case_in_x,
                          wall, bottom_h - top_pcb_z - lid_rib_gap + eps]);
            // side wall closing the step between the USB wall and the rib, one
            // piece from the lid's top face: full height in front of the
            // BlackPill, down to the rib's level (top PCB) further back
            if (usb_wall && lid_rib)
            {
                bp_front = bp(0, 0).y;                    // module's front edge
                z_low = board_top + usb_wall_bottom_gap;
                z_rib = top_pcb_z + lid_rib_gap;
                translate([side_x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(side_x1 - side_x0)
                    polygon([[usb_wall_y, z_low], [bp_front - 0.5, z_low], [bp_front - 0.5, z_rib],
                             [lid_rib_y + wall, z_rib], [lid_rib_y + wall, case_h],
                             [usb_wall_y, case_h]]);
            }
            // join the USB wall to the +X inner end wall (fills the slot in
            // front of the end wall, full height of the USB wall)
            if (usb_wall)
                translate([case_in_x - wall, usb_wall_y, board_top + usb_wall_bottom_gap])
                    cube([wall, wall_y0 - usb_wall_y + eps, bottom_h - board_top - usb_wall_bottom_gap + eps]);
            // inside of the same corner: rounded concentric with the outside,
            // so the curved part keeps the wall thickness
            if (usb_wall && usb_corner_r > wall)
                translate([case_in_x - usb_corner_r, usb_wall_y + usb_corner_r,
                           board_top + usb_wall_bottom_gap])
                    linear_extrude(bottom_h - board_top - usb_wall_bottom_gap + eps) difference()
                    {
                        translate([0, -(usb_corner_r - wall) - eps])
                            square(usb_corner_r - wall + eps);
                        circle(r = usb_corner_r - wall);
                    }
            // light pipe tubes over the status LEDs; the main board's are
            // joined into one block (optional), the BlackPill's stand alone
            if (led_pipes)
            {
                board_pipes = [for (i = [0 : len(board_leds) - 1]) led_pipe_list[i]];
                bp_pipes = [for (i = [len(board_leds) : len(led_pipe_list) - 1]) led_pipe_list[i]];
                if (board_led_block)
                    hull()
                        for (l = board_pipes)
                            translate([l.x, l.y, l.z])
                                cylinder(d = led_bore_d + 2 * led_pipe_wall, h = bottom_h - l.z + eps);
                for (l = board_led_block ? bp_pipes : led_pipe_list)
                    translate([l.x, l.y, l.z])
                        cylinder(d = led_bore_d + 2 * led_pipe_wall, h = bottom_h - l.z + eps);
            }
            // jumper chimneys: frames around the plug seats (outside chamfered
            // at 45 degrees so they print without support)
            for (r = jw_open_list)
                if (jw_plug_seat[1] > 0)
                {
                    f = jw_plug_seat[1] + jw_seat_wall;
                    za = case_h - jw_plug_seat[0] - jw_plug_seat[1];
                    hull()
                    {
                        translate([r[0] - f, r[2] - f, za])
                            cube([r[1] - r[0] + 2 * f, r[3] - r[2] + 2 * f, bottom_h - za + eps]);
                        translate([r[0] - jw_seat_wall, r[2] - jw_seat_wall, za - jw_plug_seat[1]])
                            cube([r[1] - r[0] + 2 * jw_seat_wall, r[3] - r[2] + 2 * jw_seat_wall, eps]);
                    }
                }
            // jumper chimneys
            {
                w = jw_wall;
                // middle block: four walls; where a wall is over the top PCB
                // it stops just above it, elsewhere it goes down to the board
                mx0 = jw_middle[0];
                mx1 = jw_middle[1];
                my0 = jw_middle[2];
                my1 = jw_middle[3];
                ypcb = top_pcb_back_y + top_pcb_clearance;
                zlo = board_top + jw_bottom_gap;
                zpcb = top_pcb_z + top_pcb_clearance;
                wf = jw_middle_front_wall;
                if (jw_middle_window)
                    difference()
                    {
                        translate([mx0 - w, my0 - wf, zlo])
                            cube([mx1 - mx0 + 2 * w, my1 - my0 + w + wf, bottom_h - zlo + eps]);
                        translate([mx0, my0, zlo - 1]) cube([mx1 - mx0, my1 - my0, bottom_h]);
                        // above the top PCB
                        translate([mx0 - w - 1, my0 - wf - 1, zlo - 1])
                            cube([mx1 - mx0 + 2 * w + 2, ypcb - my0 + wf + 1, zpcb - zlo + 1]);
                    }
                // +V well: walls down to the board on the open side; on the red
                // jumpers' side down to the floor, and the floor
                v = jw_v_well;
                fz = board_top + jw_v_floor[0];               // floor top
                fx = jw_v_pin[0] - jw_v_floor[2];             // floor edge
                if (jw_v_window)
                {
                    difference()
                    {
                        translate([v[0] - w, v[2] - w, board_top + jw_bottom_gap])
                            cube([v[1] - v[0] + 2 * w, v[3] - v[2] + 2 * w,
                                  bottom_h - board_top - jw_bottom_gap + eps]);
                        translate([v[0], v[2], board_top]) cube([v[1] - v[0], v[3] - v[2], bottom_h]);
                        // below the floor, the walls on the red jumpers' side are left
                        // out up to the floor edge (or past the red jumpers, if wider)
                        cx = max(fx, jw_red[1] + jw_red_clearance);
                        translate([v[0] - w - 1, v[2] - w - 1, board_top])
                            cube([cx - v[0] + w + 1, v[3] - v[2] + 2 * w + 2, fz - jw_v_floor[1] - board_top]);
                    }
                    translate([v[0] - eps, v[2] - eps, fz - jw_v_floor[1]])
                        cube([fx - v[0] + eps, v[3] - v[2] + 2 * eps, jw_v_floor[1]]);
                }
            }
            // button stems under the tongue tips
            if (buttons)
                for (b = button_pos)
                    translate([b.x, b.y, bottom_h - button_stem_len])
                        cylinder(d = button_stem_d, h = button_stem_len + eps);
            // inner back wall and inner end walls (short lips), one U-shaped
            // piece; the back corners are rounded around the back posts
            difference()
            {
                translate([0, 0, bottom_h - lid_wall_d])
                    linear_extrude(lid_wall_d + eps) lid_lip_outline(wall_y0);
                for (sx = [-1, 1])
                    if (sx == relief_end)
                        for (r = lid_wall_relief)
                            translate([sx * case_in_x - 2, -case_out_y - 1, board_top - 1])
                                cube([4, r[0] + case_out_y + 1, r[1] + 1]);
            }
        }
        for (h = board_holes)
            translate([h.x, h.y, board_top - 1])
                cylinder(d = post_hole_d, h = bottom_h - board_top);
        // round the vertical corner where the USB wall meets the +X inner
        // end wall (fits into the bottom's end wall; the lid plate stays square)
        if (usb_wall && usb_corner_r > 0)
            translate([case_in_x, usb_wall_y, -1])
                linear_extrude(bottom_h + 1) difference()
                {
                    translate([-usb_corner_r, -1]) square(usb_corner_r + 1);
                    translate([-usb_corner_r, usb_corner_r]) circle(r = usb_corner_r);
                }
        // notch over the upper terminal row (stops at the inside of the end
        // walls, so they still start on the lid when printed)
        notch_x0 = max(lid_notch_x[0], -(case_in_x - wall));
        // (stops at the side wall when there is one)
        notch_x1 = min(lid_notch_x[1], case_in_x - wall, usb_wall && lid_rib ? side_x0 : 1e9);
        if (lid_notch_y > lid_y0 && notch_x1 > notch_x0)
            translate([notch_x0, -case_out_y - 1, bottom_h - 1])
                cube([notch_x1 - notch_x0, lid_notch_y + case_out_y + 1, wall + 2]);
        // flexure buttons: one slot around both tongues (hinged toward the
        // back), with a single shared slot between them
        if (buttons)
        {
            translate([0, 0, bottom_h - 1]) linear_extrude(wall + 2) difference()
            {
                union()
                    for (b = button_pos)
                        translate([b.x - button_tw / 2 - button_slot, button_tip(b) - button_slot])
                            square([button_tw + 2 * button_slot, button_tongue[1] + button_slot]);
                for (b = button_pos)
                    translate([b.x - button_tw / 2, button_tip(b)]) square([button_tw, button_tongue[1] + 1]);
            }
            if (button_label_depth > 0)
                for (i = [0 : min(len(button_pos), len(button_labels)) - 1])
                    translate([button_pos[i].x, button_tip(button_pos[i]) - button_slot - 1.2,
                               case_h - button_label_depth])
                        linear_extrude(button_label_depth + 1)
                            text(button_labels[i], size = 2.5, halign = "center", valign = "top",
                                 font = "Liberation Sans:style=Bold");
        }
        // jumper windows, each with its plug seat
        for (r = jw_open_list)
        {
            d0 = jw_plug_seat[0];
            L = jw_plug_seat[1];
            zb = case_h - d0 - 2 * L - 1;
            window_slab(r, 0, zb, case_h + 1);
            if (L > 0)
            {
                window_slab(r, L, case_h - d0, case_h + 1);
                hull()
                {
                    window_slab(r, L, case_h - d0 - eps, case_h - d0);
                    window_slab(r, 0, case_h - d0 - L - eps, case_h - d0 - L);
                }
            }
        }
        if (jw_v_window)
        {
            v = jw_v_well;
            // labels left of the well, at the back (+12V) and front (+5V) pins
            if (jw_v_label_depth > 0)
                for (i = [0 : min(1, len(jw_v_labels) - 1)])
                    translate([v[0] - jw_wall - 0.8,
                               jw_v_pin[1] + (i == 0 ? 2.54 : -2.54), case_h - jw_v_label_depth])
                        linear_extrude(jw_v_label_depth + 1)
                            text(jw_v_labels[i], size = 2.2, halign = "right", valign = "center",
                                 font = "Liberation Sans:style=Bold");
        }
        // light guide bores, the full length of the tubes, up to the skin
        if (led_pipes)
            for (l = led_pipe_list)
                translate([l.x, l.y, l.z - 1])
                    cylinder(d = led_bore_d, h = case_h - l.z + 1 - led_skin + (led_skin > 0 ? 0 : 2));
        // keep-out around the top PCB's +X end: nothing of the lid below its
        // upper surface there (walls stand on it, like the rib)
        translate([-case_out_x - 1, top_pcb_front_y - top_pcb_clearance, -1])
            cube([top_pcb_x_end + top_pcb_clearance + case_out_x + 1,
                  lid_rib_y - top_pcb_front_y + top_pcb_clearance,
                  top_pcb_z + lid_rib_gap + 1]);
    }
}

// Slab over window r = [X from, X to, Y from, Y to], `o` bigger per side,
// between two heights, with rounded corners (concentric with the window's)
module window_slab(r, o, z0, z1)
{
    cr = max(jw_corner_r + o, 0.01);
    translate([0, 0, z0])
        linear_extrude(z1 - z0)
            hull()
                for (x = [r[0] - o + cr, r[1] + o - cr])
                    for (y = [r[2] - o + cr, r[3] + o - cr])
                        translate([x, y]) circle(r = cr, $fn = 48);
}

// ---------------------------------------------------------------------
//  TPU plug for a jumper window (assembled position)
//  r = window [X from, X to, Y from, Y to], skirt = length below the lip
// ---------------------------------------------------------------------
module plug(r, skirt)
{
    module slab(o, z0, z1)
    {
        window_slab(r, o, z0, z1);
    }
    L  = jw_plug_seat[1];
    zs = case_h - jw_plug_seat[0];          // top of the 45-degree lip
    zl = zs - L;                            // bottom of the lip
    difference()
    {
        union()
        {
            // flush top; the taper lies on the lip, so the top stays flush
            hull()
            {
                slab(L - plug_gap, zs - plug_gap, case_h - plug_edge_chamfer);
                slab(L - plug_gap - plug_edge_chamfer, case_h - eps, case_h);
            }
            hull()
            {
                slab(L - plug_gap, zs - plug_gap - eps, zs - plug_gap);
                slab(plug_grip, zl + plug_grip, zl + plug_grip + eps);
            }
            // skirt
            slab(plug_grip, zl - skirt, zl + plug_grip + eps);
        }
        // hollow inside the skirt
        slab(plug_grip - plug_skirt_wall, zl - skirt - 1, case_h - plug_top);
        // lifting notches in both X ends
        if (plug_notch[1] > 0)
        {
            nr = (pow(plug_notch[0] / 2, 2) + pow(plug_notch[1], 2)) / (2 * plug_notch[1]);
            for (x = [r[0] - L + plug_gap + plug_notch[1] - nr,
                      r[1] + L - plug_gap - plug_notch[1] + nr])
                translate([x, (r[2] + r[3]) / 2, zl])
                    cylinder(r = nr, h = case_h - zl + 1);
        }
    }
}

module plug_middle()
{
    plug([jw_middle[0], jw_middle[1], jw_middle[2], jw_middle[3]], plug_skirt[0]);
}

module plug_v()
{
    plug(jw_v_well, plug_skirt[1]);
}

// ---------------------------------------------------------------------
//  DIN mount placed on the back face (assembled view)
// ---------------------------------------------------------------------
module din_mount_assembled()
{
    // plate X -> case X, plate Y -> case Z, plate driver face (Z = T) -> back face
    multmatrix([[1, 0, 0, 0], [0, 0, -1, back_y + T], [0, 1, 0, case_h / 2], [0, 0, 0, 1]])
        mount();
}

// ---------------------------------------------------------------------
//  Output (each part in its print orientation)
// ---------------------------------------------------------------------
if (part == "bottom")
    bottom();
else if (part == "top")
    // lid on the bed
    translate([0, 0, case_h]) rotate([0, 180, 0]) top();
else if (part == "din_mount")
    // flat case-side face on the bed, jaws up
    translate([0, 0, T]) rotate([180, 0, 0]) mount();
else if (part == "plug_middle")
    // flush top on the bed, skirt up
    translate([(jw_middle[0] + jw_middle[1]) / 2, -(jw_middle[2] + jw_middle[3]) / 2, case_h])
        rotate([0, 180, 0]) plug_middle();
else if (part == "plug_v")
    translate([(jw_v_well[0] + jw_v_well[1]) / 2, -(jw_v_well[2] + jw_v_well[3]) / 2, case_h])
        rotate([0, 180, 0]) plug_v();
else
{
    color("SteelBlue") bottom();
    color("Orange", 0.8) top();
    color("LightGreen") din_mount_assembled();
    if (jw_middle_window) color("DimGray") plug_middle();
    if (jw_v_window) color("DimGray") plug_v();
}

// Info
echo(str("Jaw opening at rest (lip to lip): ", fixed_lip_x - moving_lip_x, " mm"));
echo(str("Max jaw opening (slider bottomed out): ",
         fixed_lip_x - moving_lip_x + slider_travel, " mm"));
echo(str("Lid cut back to Y = ", lid_notch_y, " over X ", lid_notch_x,
         "; USB wall at Y = ", usb_wall_y, ", opening centre X = ", usb_center[0], " Z = ", usb_center[1],
         "; buttons at ", button_pos, ", stems ", button_stem_len, " mm"));
echo(str("Case: ", 2 * case_out_x, " x ", case_out_y + back_y, " x ", case_h,
         " mm; DIN plate ", plate_length, " x ", plate_width, " mm, screws at X = +/-",
         mount_screw_spacing / 2, ", M3x", mount_screw_len, " countersunk from inside"));
echo(str("Groove: ", groove_height, " mm tall (Z ", groove_z[0], " to ", groove_z[3], "), ", groove_depth, " mm deep, flanks ", groove_angle, " deg; tooth engagement ", tooth_engagement, " mm"));
echo(str("Teeth: X ", key_x0, " to ", key_x1, " (", key_x1 - key_x0, " mm), groove X ", window_left, " to ", groove_x1));
// Rough strain estimate: each leg acts as a beam guided at both ends,
// strain = 3 * width * deflection / length^2, deflection shared by all legs.
leg_len = 2 * M2 - 2 * bend_R;
function strain_pct(stretch) = 100 * 3 * leg_width * (stretch / spring_legs) / pow(leg_len, 2);
echo(str("Spring: ", spring_legs, " legs, ", leg_width, " mm wide, gaps ", slot_width,
         " mm, legs ", leg_len, " mm long between bends"));
echo(str("Spring strain (estimate): clipped on ", strain_pct(preload),
         " %, slider bottomed out ", strain_pct(slider_travel),
         " %  (aim below ~2.5 % PLA, ~4 % PETG)"));
