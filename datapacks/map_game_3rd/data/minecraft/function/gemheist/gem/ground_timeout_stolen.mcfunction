function minecraft:gemheist/lib/load_self_code
execute if data storage gemheist:temp current run function minecraft:gemheist/vault/return_stolen with storage gemheist:temp current
kill @e[type=item_display,tag=gemheist.gem.ground,distance=..1,limit=1,sort=nearest]
scoreboard players reset @s board
scoreboard players reset @s gemheist.code
kill @s
