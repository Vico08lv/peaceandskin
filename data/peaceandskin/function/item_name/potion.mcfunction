### Function called by function peaceandskin:item_name/build
### Reconstruction du nom de l'item potion

# Sans potion (effets custom seulement)
data modify storage peaceandskin args.potion set value "minecraft:empty"
$data modify storage peaceandskin args.potion set from storage peaceandskin $(src).components."minecraft:potion_contents".potion
data modify storage peaceandskin args.potion set string storage peaceandskin args.potion 10

# Détection d'une potion strong ou long
data modify storage peaceandskin args.prefix set value ""
data modify storage peaceandskin args.prefix set string storage peaceandskin args.potion 0 7
execute if data storage peaceandskin args{prefix:"strong_"} run data modify storage peaceandskin args.potion set string storage peaceandskin args.potion 7

data modify storage peaceandskin args.prefix set value ""
data modify storage peaceandskin args.prefix set string storage peaceandskin args.potion 0 5
execute if data storage peaceandskin args{prefix:"long_"} run data modify storage peaceandskin args.potion set string storage peaceandskin args.potion 5

# Reconstruction et traduction du nom de l'item potion
function peaceandskin:item_name/potion_name with storage peaceandskin args