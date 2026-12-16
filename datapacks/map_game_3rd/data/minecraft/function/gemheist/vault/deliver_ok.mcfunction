$function minecraft:gemheist/vault/add_slot {code:$(code)}
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
tellraw @s [{"text":"§a已交付 1 颗宝石！","color":"green"}]
execute at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.5 1
