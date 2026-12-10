// RECF Achieve: Pinnacle | Lift CAD log | Brainstorm stage

#import "../_style.typ": edp-header, sign-page

= Lift CAD Log <br-lift-cad>

#edp-header("BRAINSTORM", "CAD Session: Nested C-Channel Lift")

#grid(
  columns: (1fr, 1fr, 1fr),
  [*Date:* September 14, 2026],
  [*Subsystem:* Lift and end effector],
  [*CAD version:* Early concept],
)

== Design Goal

This CAD is a bare-bones layout, not a finished build model. With our time limits, we want a clear concept to free build around, then we can adjust the hardware as we see how it fits in real life.

== Nested C-Channels and Spacing

The lift uses nested C-channels for vertical travel. We are planning to use 1/4" outside-diameter spacers from Robosource to keep the channels nested and moving smoothly. These spacers have worked best for our purposes so far, but we still need to check the real lift for binding and side play.

== End Effector and Winch

The end effector mounts to the moving lift assembly, as shown in the CAD. It carries two 5.5 W motors, so the complete assembly will be a fairly heavy load to raise. We have not weighed the assembled mechanism yet; that measurement should guide the first lift test.

Our current winch idea is a high-strength shaft with a custom 3D-printed spacer to set the drum diameter. The spacer is intended not to count toward the plastic limit. We have not chosen the final diameter, since changing it trades lift speed against available torque.

#figure(
  image("../images/cad/lift_isometric_side.png", width: 68%, height: 2.8in, fit: "contain"),
  caption: [Isometric side view of the nested C-channel lift concept, with the end effector mounted to the moving assembly.]
) <fig-lift-cad-isometric>

#block(breakable: false)[
  == Checks for the First Build

  1. Measure the moving lift and end-effector assembly after it is built.
  2. Check whether the 1/4" spacers keep the nested channels aligned through the full travel.
  3. Compare winch diameters and record the lift speed and holding behavior for each one we test.
  4. Watch for binding, side play, and any change in the channel spacing during repeated cycles.
]

#sign-page("Don Dao", "Zaid Asad", "September 14, 2026")
