##
## 执行者 = 刚刚取得赃物的玩家（@s）；在固定点生成追踪 marker 记录持有者 UUID 与原始槽位
## 对局 tick 会检查 marker 持有者是否仍在线参与，不在场则自动归还宝石
##
execute in minecraft:overworld run summon minecraft:marker 673.5 -54.0 -336.5 {Tags:["gemheist.stolen.track","gemheist.stolen.new"]}
execute in minecraft:overworld run scoreboard players operation @e[type=marker,tag=gemheist.stolen.new,limit=1] gemheist.code = @s gemheist.code
execute in minecraft:overworld run data modify entity @e[type=marker,tag=gemheist.stolen.new,limit=1] data.owner set from entity @s UUID
tag @e[type=marker,tag=gemheist.stolen.new] remove gemheist.stolen.new
