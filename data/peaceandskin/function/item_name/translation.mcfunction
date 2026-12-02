### Function called by function peaceandskin:item_name/default
### Traduction du nom de l'item en fonction de l'id

$data modify storage peaceandskin $(res).extra[0] set value {translate:"item.minecraft.$(id)"}
$execute if items entity @s $(slot) *[minecraft:item_name={translate:"block.minecraft.$(id)"}] run data modify storage peaceandskin $(res).extra[0] set value {translate:"block.minecraft.$(id)"}