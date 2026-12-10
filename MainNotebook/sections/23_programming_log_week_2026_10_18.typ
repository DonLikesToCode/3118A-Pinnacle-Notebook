#import "../_style.typ": edp-header
#import "../_weekly_log_template.typ": weekly-metadata, weekly-signatures

= Programming Log, Week of October 18 to 24, 2026 <bu-programming-week-2026-10-18>

#edp-header("BUILD", "Programming Log: Target-Based State Machine")
#weekly-metadata(
  "October 18 to October 24, 2026",
  "Tuesday, October 20; Wednesday, October 21; Friday, October 23",
)

== Autonomous Tuning

Right after the league session, we went back to autonomous and tuned the route until it could consistently hit the pin and first stack.

== State-Driven Targets

We also reworked the state machine. The active state now chooses the next movement target, and the main loop drives there. Before, the route depended more on a list of hard-coded movement calls. We wanted to change the next target by changing the state, not rewriting that whole list.

#weekly-signatures("October 18 to October 24, 2026")
