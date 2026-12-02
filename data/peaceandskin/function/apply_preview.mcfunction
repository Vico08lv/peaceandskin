### Function called by peaceandskin:station with storage peaceandskin
### Affichage de l'écran de prévisualisation de la texture et des boutons de validation / annulation

scoreboard players enable @s peaceandskin_trigger

$dialog show @s {type:"minecraft:confirmation",\
title:{type:"text",text:"Peace And Skin",color:"#B99AD7",bold:true},\
body:[\
{type:"minecraft:plain_message",width:300,contents:{type:"text",text:"Tu souhaites appliquer une texture sur un item :",color:"#BFE4C8"}},\
{type:"minecraft:item",item:$(offhand),show_decorations:false,description:{width:240,contents:[{type:"text",text:"",color:"white"},{type:"text",text:"Texture\n",color:"#7BAA8E"},$(skin_name)]}},\
{type:"minecraft:item",item:$(mainhand),show_decorations:false,description:{width:240,contents:[{type:"text",text:"",color:"white"},{type:"text",text:"Item cible\n",color:"#7BAA8E"},$(item_name)]}},\
{type:"minecraft:item",item:$(result),show_decorations:false,description:{width:240,contents:[{type:"text",text:"",color:"white"},{type:"text",text:"Résultat\n",color:"#7BAA8E"},$(item_name)]}},\
{type:"minecraft:plain_message",width:300,contents:[{type:"text",text:"\nLa texture sera consommée une fois appliquée.\nL'item ne pourra pas recevoir de nouvelle texture par la suite.\n\n",color:"#B99AD7"},{type:"text",text:"Veux-tu continuer ?",color:"#BFE4C8",bold:true}]}\
],\
yes:{label:{type:"text",text:"Appliquer la texture",color:"green"},width:150,action:{type:"run_command",command:"trigger peaceandskin_trigger set 2"}},\
no:{label:{type:"text",text:"Abandonner l'application",color:"red"},width:150}}