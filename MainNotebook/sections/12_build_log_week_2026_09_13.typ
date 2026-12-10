#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-signatures

= Build Log, Week of September 13 to 19, 2026 <bu-build-week-2026-09-13>

#edp-header("BUILD", "Weekly Build Log: Drivetrain Assembly")

#grid(
  columns: (1fr, 1fr),
  gutter: 7pt,
  [*Week:* September 13 to September 19, 2026],
  [*Scheduled practices:* Tuesday, September 15; Wednesday, September 16; Friday, September 18]
)

== Drivetrain Halves

We built up the two drivetrain halves early in the week on Tuesday, September 15, and adjusted the friction until the assemblies turned freely. The first photo shows the halves laid beside each other before we joined them.

#figure(
  image("../images/builds/drivetrain_halves_2026_09_15.jpg", width: 38%, height: 2.35in, fit: "contain"),
  caption: [The two drivetrain halves after assembly and friction adjustment.]
) <fig-week-2026-09-13-drivetrain-halves>

== Chassis Assembly and Motor Check

We followed the CAD to join the halves and put together part of the bare-bones robot structure. Shoulder screws helped us square the drivetrain so the alignment would hold after we dialed in the friction.

We checked motor wattage with a temporary brain, wire, and battery setup. Every motor stayed below about 0.1 W in this check, which points to very low drivetrain friction. We still need a loaded drive test to see how the assembly behaves once it is carrying the robot.

#figure(
  image("../images/builds/bare_bones_structure_2026_09_13_19.jpg", width: 38%, height: 2.35in, fit: "contain"),
  caption: [The drivetrain halves joined together with part of the bare-bones robot structure assembled.]
) <fig-week-2026-09-13-bare-bones-structure>

#weekly-signatures("September 13 to September 19, 2026")
