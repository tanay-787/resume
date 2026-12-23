#let data-path = sys.inputs.at("data", default: "tailored_sample.json")
#let data = json(data-path)

#let header-color = rgb("#4F0F0F")
#let link-color = rgb("#0071E3")

#set document(
  title: data.personal.name + " - Resume",
  author: data.personal.name,
)

#set page(
  paper: "a4",
  margin: 0.4in,
)

#set text(
  font: ("SF Pro Text", "SF Pro", "Helvetica Neue", "Arial"),
  size: 11pt,
  hyphenate: false,
  fill: rgb("#1D1D1F"),
)

#set par(
  justify: false,
  leading: 0.52em,
)

#show link: set text(fill: link-color)

// Renders either a plain string bullet or an array of {text, url?} segments
#let render-bullet(item) = {
  if type(item) == array {
    item.map(part => {
      if "url" in part and part.url != "" {
        link(part.url)[#part.text]
      } else {
        part.text
      }
    }).join()
  } else {
    item
  }
}

// Section Headings: uppercase, dark red (#4F0F0F), followed by titlerule
#show heading.where(level: 2): it => block(
  above: 7pt,
  below: 7pt,
  width: 100%,
)[
  #text(size: 13pt, weight: "bold", fill: header-color)[#upper(it.body)]
  #v(-10pt)
  #line(length: 100%, stroke: 0.65pt + header-color)
]

#set list(
  marker: ([•]),
  spacing: 6pt,
  indent: 0pt,
  body-indent: 0.45em,
)

// ==================== HEADER ====================
#align(center)[
  #block(below: 8pt)[
    #text(size: 24pt, weight: "bold", fill: header-color)[#data.personal.name]
  ]
  #if "title" in data.personal [
    #block(below: 10pt)[
      #text(size: 14pt, fill: header-color)[#data.personal.title]
    ]
  ]
  #text(size: 10pt)[
    #if "email" in data.personal [#link("mailto:" + data.personal.email)[#data.personal.email]]
    #if "location" in data.personal [ | #data.personal.location]
    #if "linkedin" in data.personal [ | #link(data.personal.linkedin)[#data.personal.linkedin.replace("https://", "").replace("www.", "")]]
    \
    #if "portfolio" in data.personal [#link(data.personal.portfolio)[#data.personal.portfolio.replace("https://", "").replace("www.", "")]]
    #if "github" in data.personal [ | #link(data.personal.github)[#data.personal.github.replace("https://", "").replace("www.", "")]]
    #if "phone" in data.personal and data.personal.phone != "" [ | #data.personal.phone]
  ]
]

#v(2pt)

// ==================== PROFESSIONAL SUMMARY (OPTIONAL) ====================
#if "summary" in data and data.summary != "" [
  == Summary
  #data.summary
  #v(15pt)
]

// ==================== EXPERIENCE ====================
#if "experiences" in data and data.experiences.len() > 0 [
  == Experience
  #for exp in data.experiences [
    #block(below: 15pt)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [#text(size: 12pt)[*#exp.role*] #if "company" in exp and exp.company != "" [ --- #exp.company]],
        [#text(size: 10pt)[#exp.start_date -- #exp.end_date]],
      )
      #v(-4pt)
      #if "bullets" in exp [
        #list(..exp.bullets.map(render-bullet))
      ]
    ]
  ]
]

// ==================== PROJECTS ====================
#if "projects" in data and data.projects.len() > 0 [
  == Projects
  #for proj in data.projects [
    #block(below: 13pt)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [
          #if "link" in proj and proj.link != "" [
            *#link(proj.link)[#proj.name]*
          ] else [
            *#proj.name*
          ]
          #if "tech_stack" in proj and proj.tech_stack != "" [
            | #proj.tech_stack
          ] else if "summary" in proj and proj.summary != "" [
            | #proj.summary
          ]
        ],
        [],
      )
      #v(-4pt)
      #if "bullets" in proj [
        #list(..proj.bullets.map(render-bullet))
      ]
    ]
  ]
]

// ==================== EDUCATION ====================
#if "education" in data and data.education.len() > 0 [
  == Education
  #for edu in data.education [
    #block(below: 13pt)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [
          *#edu.degree* #if "institution" in edu [ #edu.institution]
        ],
        [#text(size: 10pt)[#edu.graduation_year]],
      )
    ]
  ]
]

// ==================== ACHIEVEMENTS ====================
#if "achievements" in data and data.achievements.len() > 0 [
  == Achievements
  #for ach in data.achievements [
    #block(below: 13pt)[
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [*#ach.title*#if "organization" in ach [, #ach.organization]],
        [#text(size: 10pt)[#ach.date]],
      )
    ]
  ]
]

// ==================== SKILLS ====================
#if "skills" in data and data.skills.len() > 0 [
  == Skills
  #for skill_group in data.skills [
    *#skill_group.category:* #skill_group.items.join(", ") \
  ]
]
