### Function called by peaceandskin:handle_not_applicable
### Vérification de la compatibilité de la texture customisée et de l'item cible
### AJOUTER UNE LIGNE POUR CHAQUE NOUVELLE TEXTURE

# TEXTURE CANNE A PECHE - PECHE HIVERNALE
execute as @s if predicate peaceandskin:peche_hivernale_canne run return 1

# TEXTURE PAGAIE - LOTERIE ETE 2022
execute as @s if predicate peaceandskin:loterie/pagaie run return 1

# TEXTURE D'ITEM - HALLOWEEN 2022
execute as @s if predicate peaceandskin:halloween2022/pioche_chauve-souris run return 1
execute as @s if predicate peaceandskin:halloween2022/hachampignon run return 1
execute as @s if predicate peaceandskin:halloween2022/morsure_du_froid run return 1
execute as @s if predicate peaceandskin:halloween2022/faux_spectrale run return 1

# TEXTURE RATEAU - LOTERIE ETE 2023
execute as @s if predicate peaceandskin:loterie/rateau run return 1

# TEXTURES LCDS (Le Casse Du Siècle)
execute as @s if predicate peaceandskin:lcds_pierres run return 1

# Si rien n'est compatible
return 0