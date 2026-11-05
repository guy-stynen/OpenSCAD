// Frontale mountainbiker v5 — origineel ontwerp, afgeronde capsules + afgeronde polygonen.
// Referentie (alleen proportie-studie): frontale MTB-foto's op Wikimedia Commons.
// Lagen achter->voor; elke voorste laag snijdt een negatieve contour van 'gap' mm.
gap = 0.65;
module cap(a,b,d1,d2=undef) hull(){ translate(a) circle(d=d1); translate(b) circle(d=(d2==undef?d1:d2)); }
module path(pts,d) for(i=[0:len(pts)-2]) cap(pts[i],pts[i+1],d);
module soft(r) offset(r=r) offset(delta=-r) children();
module M() { children(); mirror([1,0]) children(); }

module calves() M() { cap([5.1,-3.9],[3.4,-7.35],1.6,1.2); }           // kuit diagonaal naar binnen
module shoes()  M() { hull(){ translate([3.0,-8.25]) circle(d=1.1); translate([4.2,-8.25]) circle(d=1.1);} } // schoen op platformpedaal
module shorts() M() { hull(){ translate([1.9,-0.2]) circle(d=2.7); translate([4.9,-2.8]) circle(d=2.1);} }
module torso()  soft(0.9) polygon([[-5.4,4.6],[-4.6,5.9],[-2.6,6.3],[2.6,6.3],[4.6,5.9],[5.4,4.6],
                                    [3.7,2.6],[3.0,-0.4],[-3.0,-0.4],[-3.7,2.6]]);
module neck()   translate([-0.75,5.4]) square([1.5,1.2]);
module face()   difference(){
                  soft(0.6) polygon([[-1.85,8.6],[1.85,8.6],[1.7,6.9],[0.7,5.95],[-0.7,5.95],[-1.7,6.9]]);
                  // zonnebril (negatief): twee glazen met neusbrug
                  M() hull(){ translate([0.55,7.75]) circle(d=0.6); translate([1.6,7.75]) circle(d=0.6); translate([1.3,7.35]) circle(d=0.6);}
                }
module helmet() difference(){
                  soft(0.7) polygon([[-2.9,9.1],[-2.5,10.7],[-1.2,11.6],[1.2,11.6],[2.5,10.7],[2.9,9.1],[0,9.35]]);
                  for (x=[-1.25,0,1.25]) translate([x,10.55]) rotate(-x*14) square([0.6,1.3],center=true);
                }
module bike()   { cap([0,-1.7],[0,-11.9],2.35,2.05);                     // smalle band frontaal
                  M() cap([2.15,-0.4],[2.05,-6.4],0.9,0.75);              // vorkpoten
                  cap([-2.2,-0.1],[2.2,-0.1],0.8);                         // kroon
                  cap([0,-0.1],[0,1.6],0.9); }                             // stuurpen
module bar()    cap([-10.4,1.75],[10.4,1.75],0.85);                       // breed recht stuur
module arms()   M() path([[4.4,5.1],[7.9,4.85],[9.35,2.45]],1.3);          // gebogen arm, elleboog naar buiten
module gloves() M() hull(){ translate([9.3,2.0]) circle(d=1.75); translate([9.85,1.75]) circle(d=1.5);}

module mtb_icon_2d() let($fn=40) {
  difference(){ calves(); offset(r=gap) union(){ shorts(); bike(); shoes(); } }
  difference(){ shoes();  offset(r=gap) bike(); }
  difference(){ shorts(); offset(r=gap) union(){ torso(); bike(); bar(); } }
  difference(){ torso();  offset(r=gap) union(){ neck(); bar(); bike(); } }
  difference(){ neck();   offset(r=gap) face(); }
  difference(){ face();   offset(r=gap) helmet(); }
  helmet();
  difference(){ bike();   offset(r=gap) bar(); }
  difference(){ bar();    offset(r=gap) gloves(); }
  difference(){ arms();   offset(r=gap) union(){ gloves(); torso(); } }
  gloves();
}
