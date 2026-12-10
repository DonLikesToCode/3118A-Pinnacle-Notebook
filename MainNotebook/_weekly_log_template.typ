#import "_style.typ": edp-header

#let weekly-signatures(date) = [
  #v(20pt)
  #line(length: 100%, stroke: 0.5pt + rgb("#334155"))
  #v(5pt)
  #text(fill: rgb("#94A3B8"))[
    #grid(
      columns: (1fr, 1fr),
      gutter: 20pt,
      [Written By: #underline(stroke: 0.5pt + rgb("#94A3B8"))[Don Dao] \ Date: #date],
      [Witnessed By: #underline(stroke: 0.5pt + rgb("#94A3B8"))[Zaid Asad] \ Date: #date]
    )
  ]
]

#let weekly-metadata(week, practices) = [
  #v(5pt)
  #text(size: 8pt)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 7pt,
      [*Week:* #week],
      [*Scheduled practices:* #practices],
    )
  ]
]
