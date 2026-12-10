#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Programming Log, Week of October 25 to 31, 2026 <bu-programming-week-2026-10-25>

#edp-header("BUILD", "Programming Log: Autonomous and Driver Practice")
#weekly-metadata(
  "October 25 to October 31, 2026",
  "Tuesday, October 27; Wednesday, October 28; Friday, October 30",
)

== Autonomous and Driver Practice

Most of our programming time went into dialing in the alliance autonomous. By the end of the week it could hit the pin and pin-cup combo consistently. We also carved out plenty of practice time for the driver, both for upcoming solo matches and to shape a new solo coding routine.

As he practiced, we adjusted the drive curve to fit how he wanted the robot to respond. The current program sets the curve gain to `7.5`. That softens the stick response at lower inputs while keeping full stick near full output.

== Drive Curve Used in DOONLIB

The chassis applies this curve to each joystick input before mixing the arcade-drive commands:

```cpp
double AbstractChassis::applyDriveCurve(double input_pct) {
    if (m_drive_curve_gain <= 0) return input_pct;
    double g = m_drive_curve_gain;
    return (std::exp(-g / 10.0)
        + std::exp((std::fabs(input_pct) - 100.0) / 10.0)
          * (1.0 - std::exp(-g / 10.0))) * input_pct;
}
```

== Arcade Drive Mixing

We use `dualArcade` for driver control. Axis 1 turns the robot, Axis 3 drives it forward and backward, then the chassis combines those commands into left- and right-side voltage:

```cpp
void AbstractChassis::dualArcade(double x_scale, double y_scale) {
    m_is_moving = true;
    double cartesian_x_out = applyDriveCurve(master.Axis1.position(vex::percent)) * x_scale;
    double cartesian_y_out = applyDriveCurve(master.Axis3.position(vex::percent)) * y_scale;

    double left_out = (cartesian_y_out + cartesian_x_out) / 100.0 * 12.0;
    double right_out = (cartesian_y_out - cartesian_x_out) / 100.0 * 12.0;

    driveChassisVoltage(left_out, right_out);
}
```

#text(size: 8pt, fill: rgb("#94A3B8"))[
  *Code reference:* `DOONLIB/src/chassis.cpp` and `src/robot-control/subsystem-control.cpp`. The driver loop calls `Chassis.dualArcade(0.75, -1.0)` and the curve gain is set with `Chassis.setDriveCurve(7.5)`.
]

#weekly-signatures("October 25 to October 31, 2026")
