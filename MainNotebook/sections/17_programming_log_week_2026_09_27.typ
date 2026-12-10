#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Programming Log, Week of September 27 to October 3, 2026 <bu-programming-week-2026-09-27>

#edp-header("BUILD", "Programming Log: State Machine and PID")
#weekly-metadata(
  "September 27 to October 3, 2026",
  "Tuesday, September 29; Wednesday, September 30; Friday, October 2",
)

== State Machine in Subsystem Control

In the early version, the teleop logic and subsystem PID setup were together in `subsystem-control.cpp`. The wrist control used a small `WristMove` state machine inside `robotTeleop()`, not a separate library. Each loop checked the controller buttons and encoder positions, then picked the next action. It ran again about every 20 milliseconds.

The wrist states were `WRIST_LOADING`, `WRIST_TO_SCORING`, and `WRIST_TO_POST`. The lift itself was moved with L1 and L2, while the code watched for the lift to reach its scoring zone.

#table(
  columns: (1.25fr, 1fr, 3fr),
  inset: 4pt,
  stroke: 0.5pt + rgb("#475569"),
  [*State or condition*], [*Position target*], [*What the loop did*],
  [`WRIST_LOADING`], [10 degrees], [With an intake trigger held, the wrist PID moved toward its loading position. The lift PID returned the lift toward 5 degrees.],
  [Lift in scoring zone], [450 degrees], [When the lift was within 15 degrees of this position and L1 was pressed, the state changed to `WRIST_TO_SCORING`. This was a trigger zone, not a lift PID command.],
  [`WRIST_TO_SCORING`], [95 degrees], [The wrist moved toward its scoring position. Once it was within 3 degrees, the code stopped the wrist motor.],
  [`WRIST_TO_POST`], [100 degrees], [After X started the scoring sequence, the code waited 800 milliseconds before moving the wrist to its post position. The end effector stopped after 4.5 seconds.],
)

== PID Setpoints

PID compares a setpoint with the measured encoder position. The difference is the error, `$e(t) = target - position$`. In the continuous form, the output is:

$u(t) = K_p e(t) + K_i integral_0^t e(tau) dif tau + K_d frac(d e(t), d t)$

`K_p`, `K_i`, and `K_d` are the gains, or constants, that scale the three parts. Proportional output reacts to the error right now. Integral output builds from error that sticks around, while the derivative term responds to how quickly the error changes and can help calm the motion.

Our code used samples rather than a time-scaled integral or derivative: it added each error to the integral and used the difference from the previous error for the derivative. The teleop loop waited 20 milliseconds each pass, so these gains were tied to that timing. We also limited the integral term so it could not keep growing without bounds.

The early lift gains were `(0.75, 0.1, 3.0)`. The wrist gains were `(0.07, 0, 0)`, so the wrist controller used only the proportional part. In this setup, the lift PID returned toward its 5-degree loading position, and the wrist PID moved to 10, 95, or 100 degrees as the state changed. The 450-degree lift value only triggered the wrist scoring state. The code shows how we aimed for repeatable positions, but it does not include measurements of the error across repeated moves.

#weekly-signatures("September 27 to October 3, 2026")
