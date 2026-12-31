##
## 节日游戏：元旦·烟花大战 命中结算（执行者 = 被烟花命中的玩家）
## 每命中一枪固定扣 5 点（原版 Health 20 点制）：剩余生命 > 5 时扣 5；剩余生命 <= 5 时模拟淘汰、不直接打死
##
execute unless score festival.state state matches 3 run return 0
execute unless score festival.mode board matches 1 run return 0
execute unless entity @s[tag=festival.play,gamemode=adventure] run return 0
execute store result score festival.hp temp run data get entity @s Health
execute if score festival.hp temp matches ..5 run return run function minecraft:festival/firework/eliminate
damage @s 5 minecraft:force_damage
execute at @s run playsound entity.player.hurt player @s ~ ~ ~ 1 1
