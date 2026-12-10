#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Build Log, Week of October 4 to 10, 2026 <bu-build-week-2026-10-04>

#edp-header("BUILD", "Weekly Build Log: Match-Loader Intake")
#weekly-metadata(
  "October 4 to October 10, 2026",
  "Tuesday, October 6; Wednesday, October 7; Friday, October 9",
)

After League Night 2, the match-loader handoff was still slowing our cycles down. We had been tossing the pin and cup onto the field, intaking it in the right orientation, then scoring it. We changed the intake instead: two more counter rollers and a ramp cut from polycarbonate, freebuilt onto the robot.

Now we can drive up to the match loader while the human player feeds the pin-cup stack onto the ramp and into the intake. That removes the extra toss-and-reorient step. We estimate the new cycle takes about one third as long as the old method, though we did not record stopwatch times.

#figure(
  image("../images/builds/match_loader_ramp_counter_rollers_2026_10_06.jpg", width: 82%, height: 3.35in, fit: "contain"),
  caption: [Two added counter rollers and the polycarbonate ramp fitted to the intake.],
) <fig-week-2026-10-04-match-loader-ramp>

#weekly-signatures("October 4 to October 10, 2026")
