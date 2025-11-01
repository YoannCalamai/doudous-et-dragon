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
title: "Doudous et Dragon - Liste des Gardienne",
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
    fill: rgb("#FEE2E2"),
    stroke: 0.5pt + rgb("#991B1B"),
    outset: 14pt,
    radius: 8pt,
    width: 100%,
    [
      #set text(font: "Delius", size: 12pt,spacing: 0.55em)
      #show strong: set text(font: "Winky sans", size: 12pt,spacing: 0.55em)
      #content
    ]
)}

// première de couv
#set page(paper: "a5", margin: 0pt)

#place(
  top + left,
  image("1erecouv-listegardienne.png", width: 100%, height: 100%, fit: "cover")
)

#pagebreak()
#set page(paper: "a5", margin: (top: 1cm, bottom: 1cm, left: 1cm, right: 1cm))
// blank page for resto verso

#pagebreak()


#note[
== ATTENTION - DOCUMENT RÉSERVÉ AUX GARDIENNES

*SPOILERS MAJEURS À L'INTÉRIEUR*
\
\
Ce document contient les cartes secrètes des Gardiennes du jeu "Doudous Dragon". Il est *EXCLUSIVEMENT* destiné à la personne qui incarnera la Gardienne pendant la partie.
\
*Si vous comptez jouer en tant que Doudou, NE LISEZ PAS CE DOCUMENT !* La magie du jeu repose sur la découverte progressive des secrets et motivations de chaque Gardienne.
]

= Introduction

Bienvenue dans l'univers des Gardiennes de "Doudous & Dragon" ! Ce document rassemble les 16 cartes de Gardiennes que vous pourrez incarner lors de vos parties.\
\
Chaque Gardienne possède sa propre personnalité, son secret et ses raisons d'agir. Ces personnages ne sont pas de simples méchants - ils sont tous porteurs d'une histoire touchante et d'un problème à résoudre. Votre rôle sera de guider les Doudous vers la compréhension et l'empathie, transformant un affrontement en moment de connexion humaine.

== Comment utiliser ces cartes

1. *Choisissez* ou tirez au hasard une carte Gardienne
2. *Lisez attentivement* toutes les informations
3. *Imprégnez-vous* de l'état d'esprit de votre personnage
4. *Révélez progressivement* les indices selon les demandes des Doudous
\
Chaque partie sera l'occasion d'aborder avec délicatesse ces sujets importants, dans un cadre ludique et bienveillant.
\
*Bon jeu, et n'oubliez pas : derrière chaque "méchant" se cache une histoire qui mérite d'être comprise !*
