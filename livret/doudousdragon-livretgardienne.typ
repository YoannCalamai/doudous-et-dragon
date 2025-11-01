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

// première de couv
#set page(paper: "a5", margin: 0pt)

#place(
  top + left,
  image("1erecouv-gardienne.png", width: 100%, height: 100%, fit: "cover")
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
= Mise en place

Une joueuse incarne la Gardienne :
- Elle choisit ou tire au hasard une carte "Gardienne" et la garde secrète aux autres joueuses. Seule la face illustrée est visible.
- Elle prend le temps nécessaire pour lire la carte et comprendre l'état d'esprit de la Gardienne qu'elle doit incarner.
\
Les autres joueuses incarnent les Doudous.
\
\
\
#note[*Note linguistique*
\
Dans ce jeu, j'ai fait le choix d'utiliser le féminin comme forme générique par défaut. Cette approche vise à questionner la convention linguistique traditionnelle du masculin universel et à donner une visibilité égale aux femmes dans le langage. Sauf indication contraire, les termes au féminin s'appliquent à toutes les personnes, indépendamment de leur genre.]

#pagebreak()

= Félicitations ! 
\
\
Vous incarnez le cœur battant de cette aventure. Derrière votre masque de férocité se cache une âme blessée qui attend d'être comprise et aidée.
\
\
Vous détenez un secret précieux qu'il faudra révéler avec subtilité. Votre défi sera de doser vos révélations : ni trop peu (les Doudous resteraient dans l'impasse), ni trop (le mystère s'évaporerait). Comme un conteur habile, laissez filtrer juste assez de lumière pour guider les Doudous vers la vérité.
\
\
En surface, menacez, grondez, libérez votre colère sur ces pauvres aventurières ! C'est votre droit, et même votre devoir de Gardienne. En profondeur, espérez secrètement qu'on découvre votre vraie nature. Au fond, vous aspirez à être comprise et aidée.
\
\
Incarner la Gardienne demande du courage : celui de révéler sa vulnérabilité, de jouer la menace tout en semant les indices de sa guérison. C'est un rôle exaltant qui vous permettra d'explorer les nuances entre force et fragilité.
\
\
Alors, êtes-vous prête à ouvrir votre donjon... et votre cœur ?


#pagebreak()

= Début de partie
\
\
Pour démarrer la partie, il est de mise d'appliquer un rituel.
\
\
Commencez par décrire la salle dans laquelle les Doudous viennent de pénétrer sans autorisation.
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
- Doudous : "Rends-nous nos humaines !"
\
- Gardienne : "Jamais ! Elles ont osé profaner le sacré de mon refuge. Elles en paieront le prix."
\
- Doudous : "Alors, tu ne nous laisses pas le choix. Nous allons découvrir pourquoi tu es méchante !"
\
- Gardienne : "Ha Ha Ha Ha Ha"
]
#pagebreak()

= Tour de Jeu
\
\
== 1 - Les Doudous choisissent quoi faire
Les Doudous se concertent pour choisir une Action parmi les suivantes :
#[
  #set list(marker: [--])
- Ecouter : "Gardienne, raconte-nous un souvenir"
- Observer : "Gardienne, montre-nous un objet"
]
\
\
#note[*Notes*
\
Vous pouvez fournir 5 souvenirs et 5 objets maximum durant la partie.
\
\
Si tous les objets et souvenirs ont été donnés, les Doudous passent nécessairement à l'étape *Les Doudous se concertent*.]
\
\
== 2 - Les Doudous passent à l'action
Les Doudous vous demandent un souvenir ou un indice visuel.
\
Vous decrivez un indice ou racontez un souvenir en application de leur demande.
\
\
#note[*Note*
\
Vous êtes encouragée à embellir et édulcorer selon vos inspirations.
\
Chaque indice ou souvenir est révélé une seule fois.]


#pagebreak()

= Tour de Jeu (suite)
\
\
== 3 - La Gardienne libère sa rage
En tant que Gardienne, vous choisissez comment vous allez vous en prendre aux aventurières. Vous décrivez la scène.
Si vous êtes en manque d'inspiration, une liste de tortures est disponible à la page 9 de ce livret.
\
\
#note[*Note*
\
Adaptez le réalisme en fonction des autres joueuses. Les tortures sont censées être amusantes et un peu absurdes afin de ne pas mettre de pression non consentie aux autres.]
\
== 4 - Les Doudous se concertent
Les Doudous se concertent pour tenter de comprendre pourquoi vous êtes méchante.
S'ils pensent avoir compris pourquoi, ils l'annoncent clairement: 
\
\
#[
  #set align(center)
  #set text(size: 14pt)
"Nous avons compris ! Tu es ainsi car ...."
]

\
Vous confirmez ou infirmez par un signe de tête.
\
\
#note[*Notes*
\
Si les Doudous n'ont pas encore compris votre secret, ils retournent à l'étape *Les Doudous choisissent quoi faire*. Si vous avez donné tous les indices et souvenirs, ils continuent à se concerter. S'ils sont bloqués, vous pouvez également les aiguiller en improvisant des objets ou des indices.]
\
\
== 5 - Les Doudous ont compris 
Si les Doudous ont découvert votre secret, ils élaborent un plan pour vous aider.
Vous jouez cette scène avec les Doudous. Elle se finit toujours par la libération des aventurières.
\
\
= Fin du jeu

La partie se termine lorsque les Doudous vous ont aidé à régler votre problème et que les aventurières sont libres.

#pagebreak()

// tableau
= Liste des tortures

#table(
  columns: (1fr, 4fr),
  align: (center, left),
  inset: 12pt,
  
  [1], [Être chatouillée par des plumes d'autruche géantes],
  [2], [Avoir les pieds dans un bac de gelée froide et gluante],
  [3], [Subir un massage avec des glaçons qui fondent lentement],
  [4], [Avoir des limaces parcourant son corps],
  [5], [Écouter en boucle une chanson irritante],
  [6], [Avoir des bulles de savon qui éclatent constamment sur le visage],
  [7], [Sentir un munster bien fait diffusé par un ventilateur],
  [8], [Avoir des cheveux coiffés et recoiffés sans arrêt par un coiffeur maniaque],
  [9], [Être forcée de porter des chaussettes mouillées],
  [10], [Ecouter quelqu'un raconter les secrets et trésors du Donjon. Les parties révélant leur emplacement sont inaudibles],
  [11], [Subir un "supplice" de compliments excessifs et embarrassants],
  [12], [Être aspergée de confettis toutes les 30 secondes],
  [13], [Ecouter quelqu'un qui raconte des blagues nulles en permanence],
  [14], [Se faire lécher les pieds par une chèvre, attachée sur une table],
  [15], [Etre forcée de regarder quelqu'un manger très salement],
  [16], [Être obligée de porter des sous-vêtements qui gratte fait en laine de mouton mal peigné],
  [17], [Avoir des plumes qui voltigent autour de son nez sans jamais faire éternuer],
  [18], [Écouter quelqu'un qui épelle lentement chaque mot qu'il prononce],
  [19], [Subir les démonstrations enthousiastes d'un vendeur de téléachat],
  [20], [Écouter en permanence le bruit d'un stylo qui clique sans arrêt],
)
