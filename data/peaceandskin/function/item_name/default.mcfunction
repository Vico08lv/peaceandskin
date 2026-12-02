### Function called by function peaceandskin:item_name/build
### Récupération du nom de l'item, avec gestion des cas particuliers

# Supression du "minecraft:" de l'id
$data modify storage peaceandskin args.id set string storage peaceandskin $(src).id 10

# "item_name" présent dans les composants : on le récupère (correspond aux items renomés par le joueur ou par commande)
$execute if data storage peaceandskin $(src).components."minecraft:item_name" run return run data modify storage peaceandskin $(res).extra[0] set from storage peaceandskin $(src).components."minecraft:item_name"

# Livre signé : le nom est le titre
$execute if data storage peaceandskin $(src){id:"minecraft:written_book"} if data storage peaceandskin $(src).components."minecraft:written_book_content".title.raw run return run data modify storage peaceandskin $(res).extra[0] set from storage peaceandskin $(src).components."minecraft:written_book_content".title.raw

# Tête de joueur : récupération du nom du profil
$execute if data storage peaceandskin $(src){id:"minecraft:player_head"} if data storage peaceandskin $(src).components."minecraft:profile".name run return run function peaceandskin:item_name/head with storage peaceandskin args

# Bouclier avec bannière : ajouter la couleur de la bannière à la suite du nom
$execute if data storage peaceandskin $(src){id:"minecraft:shield"} run data modify storage peaceandskin args.color set from storage peaceandskin $(src).components."minecraft:base_color"
execute if data storage peaceandskin args.color run return run function peaceandskin:item_name/shield with storage peaceandskin args

# Potions et flèches à effet : reconstruction du nom de l'item en fonction de l'effet
$execute if data storage peaceandskin $(src){id:"minecraft:potion"} run data modify storage peaceandskin args.kind set value "potion"
$execute if data storage peaceandskin $(src){id:"minecraft:splash_potion"} run data modify storage peaceandskin args.kind set value "splash_potion"
$execute if data storage peaceandskin $(src){id:"minecraft:lingering_potion"} run data modify storage peaceandskin args.kind set value "lingering_potion"
$execute if data storage peaceandskin $(src){id:"minecraft:tipped_arrow"} run data modify storage peaceandskin args.kind set value "tipped_arrow"
execute if data storage peaceandskin args.kind run return run function peaceandskin:item_name/potion with storage peaceandskin args

# Cas général : item.minecraft.XXX ou block.minecraft.XXX, que l'on traduit
function peaceandskin:item_name/translation with storage peaceandskin args