##
## 兽圈争霸：调试状态查看
##
scoreboard players set ranch.active.tmp temp 0
execute store result score ranch.active.tmp temp run execute if entity @e[tag=ranch.mob,tag=!ranch.mob.caught]
function minecraft:ranch/phase2/refresh_alive
tellraw @s ["§6[兽圈争霸] §estate=",{"score":{"name":"ranch.state","objective":"state"}}," §ephase=",{"score":{"name":"ranch.phase","objective":"board"}}," §etime=",{"score":{"name":"ranch.time","objective":"board"}}," §ewait=",{"score":{"name":"wait.player","objective":"tick"}}]
tellraw @s ["§7捕获：红 ",{"score":{"name":"ranch.captured.red","objective":"board"}}," 蓝 ",{"score":{"name":"ranch.captured.blue","objective":"board"}}," §7| 存活：红 ",{"score":{"name":"ranch.alive.red","objective":"board"}}," 蓝 ",{"score":{"name":"ranch.alive.blue","objective":"board"}}," §7| 未捕获怪物：",{"score":{"name":"ranch.active.tmp","objective":"temp"}}]
tellraw @s ["§7时限：阶段一 ",{"score":{"name":"ranch.p1.limit","objective":"board"}},"s 阶段二 ",{"score":{"name":"ranch.p2.limit","objective":"board"}},"s"]
