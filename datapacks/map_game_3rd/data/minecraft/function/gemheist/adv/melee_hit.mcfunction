advancement revoke @s only gemheist/melee_hit
execute unless score gemheist.state state matches 3..99 run return 0
execute unless entity @s[tag=gemheist.play,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] run return 0
execute unless items entity @s weapon.mainhand minecraft:wooden_sword[custom_data~{gemheist_weapon:1}] run return 0
tag @s add gemheist.hit.atk