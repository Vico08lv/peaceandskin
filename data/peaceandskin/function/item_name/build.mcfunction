### Function called by function peaceandskin:station
### Function with macro : {slot:"weapon.mainhand",src:"mainhand",res:"item_name"}


$data modify storage peaceandskin $(res) set value {text:"",extra:[""]}

# Récupération du nom custom de l'item si il existe
$execute if data storage peaceandskin $(src).components."minecraft:custom_name" run data modify storage peaceandskin $(res).extra[0] set from storage peaceandskin $(src).components."minecraft:custom_name"

# Les items renommés à l'aide de l'enclume ont un nom italic par defaut, redéfini par la valeur de italic du res.extra si elle existe
$execute if data storage peaceandskin $(src).components."minecraft:custom_name" run data modify storage peaceandskin $(res).italic set value true

# Si la texture ne possède pas de nom custom, on utilise le nom de l'item dans la langue du client
$execute unless data storage peaceandskin $(src).components."minecraft:custom_name" run function peaceandskin:item_name/default with storage peaceandskin args

# Définition de la couleur du nom de l'item
function peaceandskin:item_name/rarity with storage peaceandskin args