#set text(
  font: "Delius",
  size: 12pt,
  spacing: 0.55em,
  lang: "fr"
)
#set page(
  paper: "a5"
)
#set document(
title: "Doudous et Dragon - Livret de la Gardienne",
author: "Yoann Calamai",
date: auto,
)
#set par(leading: 1em, first-line-indent: 1.8em, justify: true)

#show heading: set block(above: 1.4em, below: 1em)
#show heading.where(level: 1): set text(font: "Winky sans", size: 20pt, weight: "regular")
#show heading.where(level: 2): set text(font: "Winky sans", size: 16pt, weight: "regular")

#show link: set text(fill: blue)
#show link: underline

// function to display note block
#let note(content) = {block(
    fill: rgb("#F1F7ED"),
    stroke: 0.5pt + rgb("#2D5A27"),
    outset: 14pt,
    radius: 8pt,
    width: 100%,
    [
      #set text(font: "Delius", size: 12pt,spacing: 0.55em)
      #show strong: set text(font: "Winky sans", size: 12pt,spacing: 0.55em)
      #content
    ]
)}

// 4e de couv
#set page(paper: "a5", margin: (top: 1cm, bottom: 1cm, left: 1cm, right: 1cm))
= Crédits
\
Jeu coopératif à secret créé par *Yoann Calamai* et somptueusement illustré par *Gee* (https://ptilouk.net).
\
\
Ce jeu a été créé exclusivement à l'aide de logiciel libre (inkscape, typr, imagemagik, poppler pdf tools, bash).
\
\
Ce jeu est publié sous licence Creative Common (CC BY-NC-SA 4.0). Cela signifie que vous pouvez partager, copier, reproduire, distribuer, communiquer, réutiliser, adapter tant que vous citez l'auteur (Yoann Calamai) et que vous partagez sous la même licence, excepté à des fins commerciales.
\
\
Ce jeu a été créé dans le cadre de la jam #link("https://itch.io/jam/magie-des-doudous")[La magie des doudous]  par #link("https://axolotl-jdr.itch.io")[Axolotl] 
\
\
Merci à Tiggy et la communauté #link("https://www.cestpasdujdr.fr")[C'est pas du jdr] pour leur soutien et leur enthousiasme.
\
\
== Polices utilisées 
Winky Sans par Typofactur\
Delius par Natalia Raices
\
\
== Relecture et tests
Dalkyrie, Tiggy
\
\
== Inspirations
Tous les jeux d'Erell, tous les jeux publiés par Axolotl et tous les Doudous et Dragons résidant à la maison !

#pagebreak()


#set page(
  numbering: none,
)

= Jeu coopératif à secret
\
== de 2 à 6 joueuses à partir de 8 ans
\
== Il était une fois...
Les aventurières sont parties explorer un donjon, laissant leurs fidèles Doudous à l'auberge. Le temps passe et elles ne reviennent pas... Inquiets, les Doudous décident de partir à leur recherche ! Arrivés au cœur du donjon, ils découvrent que leurs aventurières sont retenues par la Gardienne du Donjon.
\
Pour libérer leurs aventurières, les Doudous devront comprendre la Gardienne et l'aider à résoudre son problème.
\
\
\
== Doudous, Vos humaines ont été enlevées !
\
== Découvrez le secret de la Gardienne du Donjon pour les sauver.
