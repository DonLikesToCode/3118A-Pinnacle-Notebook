#place(top + left, dx: 0pt, dy: 0pt)[
  #image(
    "../images/forms/innovate_award_submission_form_blank.png",
    width: 8.5in,
    height: 11in,
    fit: "contain",
  )
]

#place(top + left, dx: 1.55in, dy: 0.72in)[
  #text(font: "Arial", size: 10pt, fill: rgb("#111111"))[10/16/2026]
]

#place(top + left, dx: 6.18in, dy: 0.72in)[
  #text(font: "Arial", size: 5.8pt, fill: rgb("#111111"))[Pasadena Achieve High School Tournament]
]

#place(top + left, dx: 2.24in, dy: 3.02in)[
  #text(font: "Arial", size: 11pt, fill: rgb("#111111"))[3118A]
]

#place(top + left, dx: 0.52in, dy: 3.75in)[
  #block(width: 7.46in, inset: 0pt, breakable: false)[
    #set text(font: "Arial", size: 8.5pt, fill: rgb("#111111"))
    #set par(leading: 1.63em, justify: false)
    DOONLIB includes a live PID graphing utility to tune autonomous drive, turn, heading, and velocity motions. PIDTuner runs repeatable tests and sends the current error from each controller to LiveGraph on the robot Brain screen. The graph keeps recent samples, plots zero as the target, and scales its vertical bounds to fit the data. We can change gains and test limits, rerun a motion, and inspect the error curve instead of relying only on how the robot looks.
  ]
]

#place(top + left, dx: 0.52in, dy: 6.33in)[
  #text(font: "Arial", size: 9pt, fill: rgb("#111111"))[Page 38.]
]

#place(top + left, dx: 0.52in, dy: 8.28in)[
  #block(width: 7.46in, inset: 0pt, breakable: false)[
    #set text(font: "Arial", size: 8.5pt, fill: rgb("#111111"))
    #set par(leading: 1.52em, justify: false)
    Most teams we saw, including us in earlier seasons, tuned by watching the robot move and guessing which gain to change. That was hard to interpret when our tippy robot tilted or jolted forward at the end of a drive. The graph showed controller error directly. Oscillation stood out, sluggish response made us check kD, and persistent error helped us judge kI. We could adjust from the trace instead of guessing from the robot motion.
  ]
]
