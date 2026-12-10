#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Programming Log, Week of October 4 to 10, 2026 <bu-programming-week-2026-10-04>

#edp-header("BUILD", "Programming Log: PID Graph Tuner")
#weekly-metadata(
  "October 4 to October 10, 2026",
  "Tuesday, October 6; Wednesday, October 7; Friday, October 9",
)

== Tuning the Motion PIDs

We used the PID tuner in DOONLIB to tune the drive and turn motions for autonomous. We could change a gain, run the same motion, and see the error trace on the Brain screen instead of guessing from memory.

The tuner has DRIVE, TURN, HEADING, and VELOCITY tabs. We edited values such as `kP`, `kI`, `kD`, voltage limit, settling tolerance, and timeout, then ran the test again. Changes apply as we edit them, and we can stop a run from the tuner.

The default DRIVE test runs to 24 inches, then 48 inches from the same starting point; TURN starts at 90 degrees. These are test defaults, not our final tuned values. Drive also uses heading correction, while turn sends opposite voltage to the two sides.

== What the Graph Shows

The graph plots controller error, not robot position or motor voltage. Each update sends the current error to the graph, and its green `tgt` trace stays at zero. The red trace moving toward that line means the motion is getting closer to its setpoint.

Each graph keeps the latest 230 samples and adjusts its vertical scale to fit them. The sample interval comes from the test timeout divided by 230, with a 10 millisecond minimum; the motion tests check the controller every 10 milliseconds. The examples below are simulated. The tuner can save its settings to `pid_data.txt` on the Brain's SD card, but it does not save graph samples.

#figure(
  image("../images/builds/pid_error_response_examples_2026_10_06.svg", width: 100%, height: 2.2in, fit: "contain"),
  caption: [Simulated drive and turn error traces approaching zero. These are explanatory examples, not recorded Pinnacle robot data.],
) <fig-week-2026-10-04-pid-error-examples>

The graph made the difference. We tuned the driving and turning PIDs within minutes, then used those motions as we built the autonomous routine this week.

#text(size: 8pt, fill: rgb("#94A3B8"))[
  *Code reference:* Team 3118A DOONLIB, `PIDTuner` and `LiveGraph` in `DOONLIB/src/tuner.cpp` and `DOONLIB/src/interface.cpp`; error updates in `DOONLIB/src/dpid.cpp`.
]

#weekly-signatures("October 4 to October 10, 2026")
