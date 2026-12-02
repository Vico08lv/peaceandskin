### Function called by advancement peaceandskin:trigger

# Réinitialisation de l'advancement
advancement revoke @s only peaceandskin:trigger

# Détermination de l'action à effectuer en fonction de la valeur du score
execute if score @s peaceandskin_trigger matches 1 run function peaceandskin:station
execute if score @s peaceandskin_trigger matches 2 run return run function peaceandskin:apply_texture

# Gestion des valeurs de score non utiles (pour les petits malins)
execute if score @s peaceandskin_trigger matches ..-1 run return run function peaceandskin:error/invalid_trigger
execute if score @s peaceandskin_trigger matches 3.. run return run function peaceandskin:error/invalid_trigger