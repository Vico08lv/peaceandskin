### Function called by peaceandskin:station and peaceandskin:apply_texture
### Vérification des conditions d'applications de la texture
### Si retour positif : pas applicable

# CAS 1 : Pas de texture en main secondaire et/ou pas d'item en main principale
execute unless predicate peaceandskin:offhand_texture run return run function peaceandskin:error/offhand_empty
execute unless entity @s[nbt={SelectedItem:{}}] run return run function peaceandskin:error/mainhand_empty

# CAS 2 : Item qui a déjà une texture en main principale
execute as @s if predicate peaceandskin:item_avec_skin run return run function peaceandskin:error/has_skin

# CAS 3 : count différent de 1 pour l'item cible et/ou la texture
execute unless entity @s[nbt={equipment:{offhand:{count:1}}}] run return run function peaceandskin:error/wrong_item_count
execute unless entity @s[nbt={SelectedItem:{count:1}}] run return run function peaceandskin:error/wrong_item_count

# CAS 4: Test de la compatibilité de la texture et de l'item cible
execute unless function peaceandskin:handle_compatibility run return run function peaceandskin:error/incompatible_items