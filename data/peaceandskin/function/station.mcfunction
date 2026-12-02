### Function called by function peaceandskin:handle_trigger

scoreboard players set @s peaceandskin_trigger 0

# CAS 1 : Texture et item non compatibles pour application
execute if function peaceandskin:handle_not_applicable run return 0


#CAS 2 : Texture et item compatibles pour application

# Détection de texture à corriger
function peaceandskin:fix_texture/detect_broken_texture

# Store des items tenus en main principale et secondaire
data modify storage peaceandskin mainhand set from entity @s SelectedItem
data modify storage peaceandskin offhand set from entity @s equipment.offhand

# Construction de l'item final
# Copie de l'item cible
data modify storage peaceandskin result set from storage peaceandskin mainhand
# Copie des tags du skin
data modify storage peaceandskin result.components.minecraft:custom_data.Tags append from storage peaceandskin offhand.components.minecraft:custom_data.tags
# Copie du custom model data du skin
data modify storage peaceandskin result.components.minecraft:custom_model_data.floats set from storage peaceandskin offhand.components.minecraft:custom_model_data.floats
#Ajout de la ligne de lore correspondant à la signature de la texture
data modify storage peaceandskin result.components."minecraft:lore" insert -1 from storage peaceandskin offhand.components.minecraft:lore[-2]

# Reconstruction des noms des items pour l'affichage du dialogue de prévisualisation de l'application
# Nom de l'item cible
data modify storage peaceandskin args set value {slot:"weapon.mainhand",src:"mainhand",res:"item_name"}
function peaceandskin:item_name/build with storage peaceandskin args
# Nom de la texture (overkill ici, car la texture aura toujours un custom_name)
data modify storage peaceandskin args set value {slot:"weapon.offhand",src:"offhand",res:"skin_name"}
function peaceandskin:item_name/build with storage peaceandskin args

# Affichage du dialogue de prévisualisation de l'application
function peaceandskin:apply_preview with storage peaceandskin

# Supression des storages
data remove storage peaceandskin result
data remove storage peaceandskin mainhand
data remove storage peaceandskin offhand
data remove storage peaceandskin item_name
data remove storage peaceandskin skin_name
data remove storage peaceandskin args