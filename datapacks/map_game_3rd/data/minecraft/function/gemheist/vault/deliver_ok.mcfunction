$function minecraft:gemheist/vault/add_slot {code:$(code)}
## 交付后取消赃物追踪 marker（普通宝石无 marker，不会命中）
execute if entity @s[tag=gemheist.carry.stolen] run function minecraft:gemheist/gem/stolen_untrack
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
tellraw @s [{"text":"§a已交付 1 颗宝石！","color":"green"}]
execute at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.5 1
