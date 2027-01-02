tag @a[tag=gemheist.hit.vic,team=!gemheist.yellow,team=!gemheist.wait,team=!play.total,gamemode=adventure,distance=..4.5,sort=nearest,limit=1] add gemheist.hit.choose
execute if entity @a[tag=gemheist.hit.choose] run function minecraft:gemheist/combat/apply_from_attacker
tag @a[tag=gemheist.hit.choose] remove gemheist.hit.choose
tag @s remove gemheist.hit.atk
