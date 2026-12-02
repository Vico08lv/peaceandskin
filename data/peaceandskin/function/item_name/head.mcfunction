### Function called by function peaceandskin:item_name/build
### Reconstruction et traduction du nom de l'item "Tête de PSEUDO"

$data modify storage peaceandskin $(res).extra[0] set value {translate:"block.minecraft.player_head.named",with:[""]}
$data modify storage peaceandskin $(res).extra[0].with[0] set from storage peaceandskin $(src).components."minecraft:profile".name