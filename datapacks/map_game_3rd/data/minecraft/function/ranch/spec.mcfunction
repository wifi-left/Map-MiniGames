##
## 兽圈争霸：对局进行中加入者转旁观并传送到当前阶段旁观位置
##
gamemode spectator @s
execute if score ranch.state state matches 4 in minecraft:overworld run function minecraft:ranch/tp/spec2
execute if score ranch.state state matches 100 in minecraft:overworld run function minecraft:ranch/tp/spec2
execute unless score ranch.state state matches 4 unless score ranch.state state matches 100 in minecraft:overworld run function minecraft:ranch/tp/spec1
tellraw @s ["§c兽圈争霸对局正在进行中，你将以旁观者身份观看本场，下一场可参加。"]
