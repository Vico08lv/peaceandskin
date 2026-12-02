### Function called by function peaceandskin:station
### Gestion des textures existantes cassées ou mal définies

# Ajout d'une ligne de lore manquante dans les 5 textures du donjon LCDS
execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_data~{Tags:["lcds_pierre"]},minecraft:custom_model_data={floats:[601.0f]}] run function peaceandskin:fix_texture/fix_lcds_pierre {custom_model_data:"601",pierre:"citrine"}
execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_data~{Tags:["lcds_pierre"]},minecraft:custom_model_data={floats:[602.0f]}] run function peaceandskin:fix_texture/fix_lcds_pierre {custom_model_data:"602",pierre:"saphir"}
execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_data~{Tags:["lcds_pierre"]},minecraft:custom_model_data={floats:[603.0f]}] run function peaceandskin:fix_texture/fix_lcds_pierre {custom_model_data:"603",pierre:"rubis"}
execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_data~{Tags:["lcds_pierre"]},minecraft:custom_model_data={floats:[604.0f]}] run function peaceandskin:fix_texture/fix_lcds_pierre {custom_model_data:"604",pierre:"kunzite"}
execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_data~{Tags:["lcds_pierre"]},minecraft:custom_model_data={floats:[605.0f]}] run function peaceandskin:fix_texture/fix_lcds_pierre {custom_model_data:"605",pierre:"jade"}

# Ajout d'un tag manquant dans la texture CANNE A PECHE de l'événement Pêche Hivernale (précisément un retrait des accents contenus dans les tags)
execute if items entity @s weapon.offhand minecraft:flower_banner_pattern[minecraft:custom_data~{Tags:["texture_customisée","ph_skin"]}] run item modify entity @s weapon.offhand peaceandskin:fix_texture/canne_a_peche_hivernale