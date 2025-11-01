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
title: "Doudous et Dragon - Livret des Doudous",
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

// première de couv
#set page(paper: "a5", margin: 0pt)

#place(
  top + left,
  image("1erecouv-doudou.png", width: 100%, height: 100%, fit: "cover")
)

#pagebreak()
#set page(paper: "a5", margin: (top: 1cm, bottom: 1cm, left: 1cm, right: 1cm))
// blank page for resto verso

#pagebreak()


#set page(
  numbering: "1",
)
= Il était une fois...

Les aventurières sont parties explorer un donjon, laissant leurs fidèles Doudous à l'auberge. Le temps passe et elles ne reviennent pas... Inquiets, les Doudous décident de partir à leur recherche ! Arrivés au cœur du donjon, ils découvrent que leurs aventurières sont retenues par la Gardienne du Donjon.
Pour libérer leurs aventurières, les Doudous devront comprendre la Gardienne et l'aider à résoudre son problème.
\
= But du jeu

Découvrir le secret de la Gardienne du donjon et l'aider pour délivrer vos aventurières.
\
// = Matériel
// - 16 Gardiennes de donjon
// \
= Mise en place

Une joueuse incarne la Gardienne :
- Elle choisit ou tire au hasard une carte "Gardienne" et la garde secrète aux autres joueuses.
- Elle prend le temps nécessaire pour lire la carte et comprendre l'état d'esprit de la Gardienne.
\
Les autres joueuses incarnent les Doudous.
\
\
\
#note[*Note linguistique*
\
Dans ce jeu, j'ai fait le choix d'utiliser le féminin comme forme générique par défaut. Cette approche vise à questionner la convention linguistique traditionnelle du masculin universel et à donner une visibilité égale aux femmes dans le langage. Sauf indication contraire, les termes au féminin s'appliquent à toutes les personnes, indépendamment de leur genre.]

#pagebreak()

= Bravo ! 
\
Vous avez choisi d'incarner un Doudou, et c'est un choix magnifique. Vous êtes l'essence même de l'amour inconditionnel, cette force inébranlable qui transforme le monde une étreinte à la fois.
\
\
Face à la colère et aux menaces, vous répondez par l'empathie et la compassion. Ne vous y trompez pas, cette approche n'a rien de naïf : c'est au contraire d'un courage extraordinaire dont vous faites preuve. Là où d'autres voient un monstre effrayant, vous pressentez une âme en détresse qui a simplement besoin d'être comprise.
\
\
Votre mission est claire : sauver celles qui comptent pour vous. Mais votre méthode est unique. Plutôt que d'affronter la méchanceté par la force, vous choisirez de percer le mystère qui se cache derrière. Chaque indice découvert, chaque souvenir partagé vous rapprochera de la vérité : pourquoi cette créature souffre-t-elle ? Comment pouvez-vous l'aider à retrouver la paix ?
\
\
Au fond, vous le savez : même les cœurs les plus endurcis peuvent se réchauffer. Il suffit parfois d'un peu de patience, de beaucoup d'amour et de la conviction sans faille que personne n'est vraiment méchant pour toujours.

#pagebreak()

= Début de partie
\
\
Pour démarrer la partie, il est de mise d'appliquer un rituel.
\
\
La Gardienne commence par décrire la salle dans laquelle vous venez d'arriver.
\
\
\
Jouez ensuite le dialogue suivant :
\
\
#[
  #set list(marker: [--])
- Gardienne : "Bienvenue chez moi ! Vous n'auriez jamais dû arriver jusqu'ici ! Vous allez périr dans d'atroces souffrances ! Ha ha ha !"
\
- Doudous : "Rend nous nos humaines !"
\
- Gardienne : "Jamais ! Elles ont osé profaner le sacré de mon refuge. Elles en paieront le prix."
\
- Doudous : "Alors, tu ne nous laisse pas le choix. Nous allons découvrir pourquoi tu es méchante !"
\
- Gardienne : "Ha Ha Ha Ha Ha"
]
#pagebreak()

= Tour de Jeu
\
\
== 1 - Les Doudous choisissent quoi faire
Vous vous concertez entre Doudous pour choisir une Action parmi les suivantes :
#[
  #set list(marker: [--])
- Ecouter : "Gardienne, raconte-nous un souvenir"
- Observer : "Gardienne, montre-nous un objet"
]

== 2 - Les Doudous passent à l'action
En interprétant les Doudous, vous demandez à la Gardienne un souvenir ou un indice visuel.
\
La Gardienne décrit un indice ou raconte un souvenir en conséquence.
\
Elle révèle un indice ou un souvenir en application de votre demande.
\
\
#note[*Notes*
\
La Gardienne peut fournir 5 souvenirs et 5 objets maximum durant la partie.
\
\
Si tous les objets et souvenirs ont été donné, vous passez nécessairement à l'étape *Les Doudous se concertent*.]
\
\

== 3 - la Gardienne libère sa rage
La Gardienne choisit comment elle va s'en prendre à vos aventurières. Elle décrit la scène.

#pagebreak()

= Tour de Jeu (suite)
\
\
== 4 - Les Doudous se concertent
Vous vous concertez pour tenter de comprendre pourquoi la Gardienne est méchante.
Si vous pensez avoir compris pourquoi la Gardienne est méchante, vous annoncez clairement: 
\
\
#[
  #set align(center)
  #set text(size: 14pt)
"Nous avons compris ! Tu es ainsi car ...."
]

\
La Gardienne confirme ou infirme par un signe de tête.
\
\
#note[*Notes*
\
Si vous n'avez pas encore compris le secret de la Gardienne, vous retournez à l'étape *Les Doudous choisissent quoi faire*. Si la Gardienne vous a donné tous les indices et souvenirs, continuez à vous concerter.]
\
\
== 5 - Les Doudous ont compris 
Si vous avez trouvé la raison de la Gardienne, vous élaborez un plan pour aider la Gardienne.
Vous jouez cette scène avec la Gardienne. Elle se finit toujours par la libération des aventurières.
\
\
= Fin du jeu

La partie se termine lorsque vous avez aidé la Gardienne à régler son problème et que les aventurières sont libres.

