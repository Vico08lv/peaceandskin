### Function called by function peaceandskin:fix_texture/detect_broken_texture
### Function with macro : {custom_model_data:"601",pierre:"citrine"}

# Détecte la pierre et modifie son lore
$execute if items entity @s weapon.offhand minecraft:diamond[minecraft:custom_model_data={floats:[$(custom_model_data).0f]}] if data entity @s equipment.offhand.components."minecraft:lore"[9] unless data entity @s equipment.offhand.components."minecraft:lore"[10] run item modify entity @s weapon.offhand peaceandskin:fix_texture/lore_lcds/$(pierre)