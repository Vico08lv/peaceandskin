### Called with command_block

# Tue les eventuels mannequins et interaction existants à la meme position
execute positioned ~ ~1.5 ~ if entity @e[type=mannequin,tag=peaceandskin,distance=..0.1] run kill @e[type=mannequin,tag=peaceandskin,distance=..0.1]
execute positioned ~ ~1.5 ~ if entity @e[type=interaction,tag=peaceandskin,distance=..0.1] run kill @e[type=interaction,tag=peaceandskin,distance=..0.1]

# Place un mannequin et l'interaction permettant d'accéder au PeaceAndSkin
summon mannequin ~ ~1.5 ~ {Air:300s,OnGround:0b,Invulnerable:1b,fall_distance:0f,PortalCooldown:0,DeathTime:0s,FallFlying:0b,AbsorptionAmount:0f,Health:20f,main_hand:"right",pose:"standing",immovable:true,hide_description:true,Motion:[0.0,0.0,0.0],Rotation:[315F,0F],profile:{"properties":[{"name":"textures","value":"ewogICJ0aW1lc3RhbXAiIDogMTc2NzcwNzA2MjI5OSwKICAicHJvZmlsZUlkIiA6ICI2M2VkZjY1ZDcxNmE0NGZmYmUzOWU5MWVkMmNiMjM3YyIsCiAgInByb2ZpbGVOYW1lIiA6ICJ2aWxlX3NsYXZlbWFzdGVyIiwKICAic2lnbmF0dXJlUmVxdWlyZWQiIDogdHJ1ZSwKICAidGV4dHVyZXMiIDogewogICAgIlNLSU4iIDogewogICAgICAidXJsIiA6ICJodHRwOi8vdGV4dHVyZXMubWluZWNyYWZ0Lm5ldC90ZXh0dXJlLzlhYzAxNGMxYTFkZTBmODRkNWM0MTJiNzE1OTliN2JhZDkyNDJjYjkxNjY1MzhlYzA1ZmE3MTBmMWY5M2FkODkiLAogICAgICAibWV0YWRhdGEiIDogewogICAgICAgICJtb2RlbCIgOiAic2xpbSIKICAgICAgfQogICAgfQogIH0KfQ=="}]},main_hand:"right",Tags:["peaceandskin"]}
summon interaction ~ ~1.5 ~ {width:0.7f,height:1.9f,response:1b,Tags:["peaceandskin"]}