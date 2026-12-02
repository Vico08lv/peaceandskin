### Function called by function peaceandskin:item_name/build
### Définition de la couleur du nom de l'item

# Définition de la rareté de base
$data modify storage peaceandskin $(res).color set value "white"
$execute if items entity @s $(slot) *[minecraft:rarity="uncommon"] run data modify storage peaceandskin $(res).color set value "yellow"
$execute if items entity @s $(slot) *[minecraft:rarity="rare"] run data modify storage peaceandskin $(res).color set value "aqua"
$execute if items entity @s $(slot) *[minecraft:rarity="epic"] run data modify storage peaceandskin $(res).color set value "light_purple"

# Changement de couleur dû aux enchantements
$execute if data storage peaceandskin $(src).components."minecraft:enchantments" if data storage peaceandskin $(res){color:"aqua"} run data modify storage peaceandskin $(res).color set value "light_purple"
$execute if data storage peaceandskin $(src).components."minecraft:enchantments" if data storage peaceandskin $(res){color:"white"} run data modify storage peaceandskin $(res).color set value "aqua"
$execute if data storage peaceandskin $(src).components."minecraft:enchantments" if data storage peaceandskin $(res){color:"yellow"} run data modify storage peaceandskin $(res).color set value "aqua"