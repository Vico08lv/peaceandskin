## Test function
### Vérification des conditions d'application de la texture

tellraw @s ["",{"text":"[PeaceAndSkin] ","color":"#B99AD7"},{"text":"Tests d'applicabilité de la texture :","color":"#7BAA8E"}]

# Test l'existence d'une texture en main secondaire
execute if predicate peaceandskin:offhand_texture run tellraw @s ["",{"text":"Texture en main secondaire : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute unless predicate peaceandskin:offhand_texture run tellraw @s ["",{"text":"Texture en main secondaire : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]

# Test l'existence d'un objet en main principale
execute if entity @s[nbt={SelectedItem:{}}] run tellraw @s ["",{"text":"Objet en main principale : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute unless entity @s[nbt={SelectedItem:{}}] run tellraw @s ["",{"text":"Objet en main principale : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]

# Test l'existence d'un objet ne possédant pas de texture en main principale
execute unless predicate peaceandskin:item_avec_skin run tellraw @s ["",{"text":"Pas de texture sur l'objet en main principale : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute if predicate peaceandskin:item_avec_skin run tellraw @s ["",{"text":"Pas de texture sur l'objet en main principale : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]

# Test du count de l'objet en main secondaire
execute if entity @s[nbt={equipment:{offhand:{count:1}}}] run tellraw @s ["",{"text":"Quantité de l'objet en main secondaire (1) : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute unless entity @s[nbt={equipment:{offhand:{count:1}}}] run tellraw @s ["",{"text":"Quantité de l'objet en main secondaire (1) : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]

# Test du count de l'objet en main principale
execute if entity @s[nbt={SelectedItem:{count:1}}] run tellraw @s ["",{"text":"Quantité de l'objet en main principale (1) : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute unless entity @s[nbt={SelectedItem:{count:1}}] run tellraw @s ["",{"text":"Quantité de l'objet en main principale (1) : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]

# Test de la compatibilité de la texture et de l'objet cible
execute if function peaceandskin:handle_compatibility run tellraw @s ["",{"text":"Compatibilité de la texture avec l'objet cible : ","color":"#BFE4C8"},{"text":"✔","color":"#4FC447"}]
execute unless function peaceandskin:handle_compatibility run tellraw @s ["",{"text":"Compatibilité de la texture avec l'objet cible : ","color":"#BFE4C8"},{"text":"✘","color":"#FF5555"}]