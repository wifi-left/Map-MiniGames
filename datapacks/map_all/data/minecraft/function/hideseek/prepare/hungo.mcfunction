##
## 躲猫猫：猎人出动，进入追逐阶段
##
scoreboard players set hide.state state 1
scoreboard players set hide.gunlock board 20
scoreboard players set hide.ranktimer board 0
scoreboard players set hide.lithold board -1
scoreboard players set hide.litlock board 15
# 猎人出发后再高亮全部节点，避免躲藏者提前蹲点
function hideseek/node/reveal
# 猎人出发时刷新一次补给箱（清空后按战利品表重填）
function hideseek/supply/refill_all
effect clear @a[team=hide.play.hun,gamemode=adventure] minecraft:slowness
execute as @a[team=hide.play.hun,gamemode=adventure] run function hideseek/config/hun_spawn
execute as @a[team=hide.play.hun,gamemode=adventure] run function hideseek/during/hunitem

tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] 猎人出动！请小心！\n",color:"red"},{"text":"猎人出发 15 秒后才能点亮节点；全部点亮并守到最后 60 秒获胜。\n",color:"green"}]
tellraw @a[team=hide.play.hun] [{"text":"\n[躲猫猫] 出发！前 20 秒枪械不可用。\n",color:"gold"}]
tellraw @a[team=hide.play.ani] [{"text":"[躲猫猫] 补给箱已刷新。","color":"green"}]
tellraw @a[team=hide.play.hun] [{"text":"[躲猫猫] 补给箱已刷新。","color":"green"}]
title @a[team=hide.play.hun] title {"text":"出发！","color":"aqua","bold":true}
title @a[team=hide.play.hun] subtitle {"text":"寻找伪装成方块的玩家！","color":"gold"}
