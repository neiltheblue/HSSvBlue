$fn = 64;
grid = 1.27;

diode_gauge_mm = 0.508;
wire_gauge_mm = 0.559;
hzExpComp = 1.15;

pin2 = [-2*grid, 4*grid, 1.4];
pin1 = [3*grid, 2*grid, 1.7];

// diameter of support rod
rod_dia=1.4;

stem = [0, 0, 3.80];
peg1 = [-4*grid, 0, 2.1];
peg2 = [4*grid, 0, 2.1];
base = [11*grid, 11*grid, rod_dia*3.3];

diode_dia = diode_gauge_mm * 0.98;
wire_dia = wire_gauge_mm * 1.1;

diode_angle = -6;

// diode rod position to adjust contact
// +ve moved rod closer to switch pole
rod_diode_tol=0.7;

rod_join_tol=0.0;

// extra diode tolerance to prevent breaking/forced fitting
diode_tol=0.5;

// diode_mock();

module grid_rod(){
    
    if (rod_dia > 0) {
        translate([0, -4*grid+rod_join_tol, base.z/2-0.8*rod_dia])    
        rotate([0,90,0])
        rotate([0,0,45])
        translate([-rod_dia/2, -rod_dia/2,-10])
        cube([rod_dia, rod_dia, 20]);
                
        translate([grid*4-rod_dia*2+rod_diode_tol
                    , grid, -base.z/2+0.8*rod_dia])      
        rotate([90,0,0])
        rotate([0,0,45])
        translate([-rod_dia/2, -rod_dia/2,-10])
        cube([rod_dia, rod_dia, 20]);        
    }
}

rotate([0,180,0])
difference(){
    make_body();

    left_pin_wire_slots();

    if (rod_dia == 0){
        right_pin_wire_slots();
    }
    
    diode_slot();
}

module make_body(){
    difference(){
        translate([0, 0, 0]){
            cube([base.x, base.y, base.z], center = true);
        }
        
        grid_rod();

        // Side Slots for removal
        translate([7.75, 0, 0])
            rotate([0, 45, 0])
                cube([2, 20, 2], center = true);

        translate([-7.75, 0, 0])
            rotate([0, 45, 0])
                cube([2, 20, 2], center = true);

        translate([0, 7.75, 0])
            rotate([45, 0, 0])
                cube([20, 2, 2], center = true);

        translate([0, -7.75, 0])
            rotate([45, 0, 0])
                cube([20, 2, 2], center = true);

        // Main Stem Clamp
        translate([stem.x, stem.y, 0]){
            cylinder(h=base.z*2, d=stem[2], center = true);
        }

        translate([0, -5, 0]){
            cube([3, 10, base.z*2], center = true);
        }

        // PCB Mount Pegs
        translate([peg1.x, peg1.y, 0]){
            cylinder(h=base.z*2, d=peg1[2], center = true);
        }

        translate([peg2.x, peg2.y, 0]){
            cylinder(h=base.z*2, d=peg2[2], center = true);
        }

        // Switch Pins
        translate([pin2.x, pin2.y, 0]){
            cylinder(h=base.z*2, d=pin2[2], center = true);
        }

        translate([pin1.x, pin1.y, 0]){
            cylinder(h=base.z*2, d=pin1[2], center = true);
        }

    }
}

module left_pin_wire_slots(){
    // Diode Pin Wire Channels
    translate([-2*grid, 5*grid, 0])
        cube([1.5*diode_dia, 3, base.z*2], center = true);

    translate([-4*grid, 4.5*grid, -base.z/2])
        cube([5, 1.25*diode_dia, 3*diode_dia], center = true);
    
    translate([-4*grid, 4.5*grid, base.z/2])
        cube([5, 1.25*diode_dia, 3*diode_dia], center = true);    

    translate([-5.25*grid, 4.5*grid, 0])
        cube([1, 1.25*diode_dia, base.z*2], center = true);

    translate([0, -4*grid, 0.75*wire_dia])
        cube([20, wire_dia, wire_dia], center = true);
    
    translate([-5.25*grid, -4*grid, 0])
        cube([1, wire_dia, base.z*2], center = true);
    
    translate([5.25*grid, -4*grid, 0])
        cube([1, wire_dia, base.z*2], center = true);    
    
    translate([-4*grid, -4*grid, -base.z/2])
        cube([4, wire_dia, 3*diode_dia], center = true);

}

module right_pin_wire_slots(){
    translate([pin1.x, 4*grid, -base.z/2])
        cube([1.2*wire_dia, 4*grid, 3*wire_dia], center = true);
    translate([pin1.x, 5.5*grid, 0])
        cube([1.2*wire_dia, 2, base.z], center = true);
}

module diode_slot(){
    union(){
        // Diode Body + Other Leg
        translate([-2.45*grid, -1.5*grid, -1.5])
            rotate([0, 0, diode_angle]){
                cube([2.0+diode_tol, 3.5+diode_tol, 2.1], center = true);
            }
        translate([-2.45*grid, -1.5*grid, -base.z/2])
            rotate([0, 0, diode_angle]){
                translate([0, 2, 0])
                    cube([diode_dia+diode_tol/2, 11, 2.5], center = true);
                translate([0, -3.25, 0])
                    cylinder(h=2.5, d=1.75, center = true);
            }
    }
}

module diode_mock(){
    translate([-2.45*grid, -1.5*grid, -0.75])
        rotate([0, 0, diode_angle])
            rotate([90, 0, 0]){
                cylinder(h=3.2, d=2, center = true);
                cylinder(h=100, d=diode_dia, center = true);
            }
}