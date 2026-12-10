#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Build Log, Week of September 27 to October 3, 2026 <bu-build-week-2026-09-27>

#edp-header("BUILD", "Weekly Build Log: Intake and Goal Aligner")
#weekly-metadata(
  "September 27 to October 3, 2026",
  "Tuesday, September 29; Wednesday, September 30; Friday, October 2",
)

== Intake Setup

We passed on League Night 1 because the robot was not ready to compete. This week was about getting it ready for League Night 2 on October 5. By the end, most of the robot was together, and the intake was finally working well enough to move on.

We kept swapping flex wheels on the pre-roller until the geometry worked. The half-cut wheels compressed more, so we put them on one side and full wheels on the other. That gave the roller a bias. We cut the wheels with a box cutter, using a simple cylindrical 3D-printed jig to guide the cut. The sketch is only a visual guide, not a dimensioned design.

Mounting the end effector on the lift went smoothly. The extended-lift photo shows the assembly.

== Goal Aligner

We also drew a polygon-shaped goal aligner in CAD for the back of the drivebase. It should make it easier for the driver to line up with a goal before scoring. The geometry view shows the outline; the robot photo shows the aligner and intake installed, before we mounted the end effector.

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 6pt,
  [
    #figure(
      image("../images/builds/intake_pre_roller_bias_wheels_2026_10_02.jpg", width: 100%, height: 1.55in, fit: "contain"),
      caption: [Pre-roller with half-cut wheels on one side and full wheels on the other.],
    ) <fig-week-2026-09-27-intake-bias>
  ],
  [
    #figure(
      image("../images/builds/flex_wheel_cutting_jig_schematic_2026_09_29.svg", width: 100%, height: 1.55in, fit: "contain"),
      caption: [Schematic of the cylindrical 3D-printed guide and box cutter.],
    ) <fig-week-2026-09-27-flex-wheel-jig>
  ],
  [
    #figure(
      image("../images/builds/lift_extended_end_effector_2026_10_02.jpg", width: 100%, height: 1.55in, fit: "contain"),
      caption: [Extended lift with the end effector mounted.],
    ) <fig-week-2026-09-27-lift-end-effector>
  ],
  [
    #figure(
      image("../images/builds/goal_aligner_polygon_geometry_2026_10_02.png", width: 100%, height: 1.55in, fit: "contain"),
      caption: [Updated polygon outline for the goal aligner.],
    ) <fig-week-2026-09-27-aligner-geometry>
  ],
  [
    #figure(
      image("../images/builds/robot_with_rear_aligner_2026_10_02.jpg", width: 100%, height: 1.55in, fit: "contain"),
      caption: [Aligner and intake mounted on the robot before the end effector was attached.],
    ) <fig-week-2026-09-27-aligner-mounted>
  ],
)

#weekly-signatures("September 27 to October 3, 2026")
