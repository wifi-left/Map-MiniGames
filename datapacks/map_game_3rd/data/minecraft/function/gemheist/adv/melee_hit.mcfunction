advancement revoke @s only gemheist/melee_hit
execute unless score gemheist.state state matches 3..99 run return 0
execute unless entity @s[team=gemheist.red,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.blue,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.yellow,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] unless entity @s[team=gemheist.green,gamemode=adventure,tag=!gemheist.carry,tag=!gemheist.dead] run return 0
execute unless items entity @s weapon.mainhand minecraft:wooden_sword[custom_data~{gemheist_weapon:1}] run return 0
tag @s add gemheist.hit.atk