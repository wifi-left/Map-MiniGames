##
## 执行者 = 赃物追踪 marker（@s）；UUID 与目标玩家一致时移除 marker 与其计分项
##
execute store result score UUID.0 temp run data get entity @s data.owner[0]
execute store result score UUID.1 temp run data get entity @s data.owner[1]
execute store result score UUID.2 temp run data get entity @s data.owner[2]
execute store result score UUID.3 temp run data get entity @s data.owner[3]
execute if score UUID.0 temp = UUID.target.0 temp if score UUID.1 temp = UUID.target.1 temp if score UUID.2 temp = UUID.target.2 temp if score UUID.3 temp = UUID.target.3 temp run scoreboard players reset @s gemheist.code
execute if score UUID.0 temp = UUID.target.0 temp if score UUID.1 temp = UUID.target.1 temp if score UUID.2 temp = UUID.target.2 temp if score UUID.3 temp = UUID.target.3 temp run kill @s
