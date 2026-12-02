### Function called by function peaceandskin:handle_trigger
### Applique la texture à l'item

# Test de compatibilité avant l'application définitive
execute if function peaceandskin:handle_not_applicable run return 0

# Récupération de l'item texture
data modify storage peaceandskin offhand set from entity @s equipment.offhand

# Vérification des l'existence des données de la texture
execute unless data storage peaceandskin offhand.components."minecraft:custom_data".Tags[0] run return run function peaceandskin:error/missing_data
execute unless data storage peaceandskin offhand.components."minecraft:custom_model_data".floats[0] run return run function peaceandskin:error/missing_data
execute unless data storage peaceandskin offhand.components."minecraft:lore"[-2] run return run function peaceandskin:error/missing_data

# Application de la texture
item modify entity @s weapon.mainhand peaceandskin:apply_texture

# Retire la texture customisée de l'inventaire du joueur
item modify entity @s weapon.offhand {type:"minecraft:set_count",count:-1,add:true}

# Tellraw, playsounds et reset score (ajouter tellraw nom de l'item + item cible a été appliqué)
tellraw @s ["",{"text":"[PeaceAndSkin] ","color":"#4FC447"},{"text":"Profite bien de ta ","color":"#A570CC"},{"source":"storage","storage":"peaceandskin","nbt":"offhand.components.\"minecraft:lore\"[-2]","interpret":true},{"text":" !","color":"#BFE4C8"}]
execute as @s run playsound minecraft:ui.loom.select_pattern ambient @s ~ ~ ~ 10 0.5
execute as @s run playsound minecraft:ui.cartography_table.take_result ambient @s ~ ~ ~ 10 0.5
scoreboard players reset @s peaceandskin_trigger

# Suppression du storage
data remove storage peaceandskin offhand