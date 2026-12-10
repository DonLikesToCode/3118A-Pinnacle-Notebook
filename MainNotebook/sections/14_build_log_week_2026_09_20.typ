#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Build Log, Week of September 20 to 26, 2026 <bu-build-week-2026-09-20>

#edp-header("BUILD", "Weekly Build Log: Lift and Intake")
#weekly-metadata(
  "September 20 to September 26, 2026",
  "Tuesday, September 22; Wednesday, September 23; Friday, September 25",
)

== Lift Spacing and Bracing

After we ran out of the 1/4-inch OD Robosource spacers, we did not have time to work out print tolerances for custom basic spacers. We printed 0.75-inch OD spacers and paired them with 0.85-inch OD fender washers instead. The wider stack still held the C-channels nested, but it changed the space available for the string, so we will need to retie and reroute it.

Basic spacers do not count toward the plastic limit, so we also printed some at custom thicknesses to form triangular lift bracing. Those spacers let us bridge gaps that we could not close with the other pieces.

== Intake Setup

We mounted the lift prototype on the robot structure with the intake in place. Our geometry check showed that the cup lip would not climb the ramp cleanly, so we installed a counter roller at the bottom of the robot. We have not recorded a test result for that change yet.

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 6pt,
  [
    #figure(
      image("../images/builds/lift_spacer_prototype_2026_09_20_26.jpg", width: 100%, height: 2.05in, fit: "contain"),
      caption: [Nested channels with the printed spacer stack.],
    ) <fig-week-2026-09-20-lift-spacers>
  ],
  [
    #figure(
      image("../images/builds/lift_intake_assembly_2026_09_20_26.jpg", width: 100%, height: 2.05in, fit: "contain"),
      caption: [Lift mounted to the structure with the intake attached.],
    ) <fig-week-2026-09-20-lift-intake>
  ],
  [
    #figure(
      image("../images/builds/intake_counter_roller_detail_2026_09_20_26.jpg", width: 100%, height: 2.05in, fit: "contain"),
      caption: [Intake and counter roller at the base of the robot.],
    ) <fig-week-2026-09-20-counter-roller>
  ],
)

#weekly-signatures("September 20 to September 26, 2026")
