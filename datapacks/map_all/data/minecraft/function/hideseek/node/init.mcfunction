##
## 躲猫猫：节点系统初始化（按总人数启用 3~6 个节点）
## 启用数量 clamp(3 + floor(总人数/12), 3, 6)；不足 6 个时从 6 个节点位里随机抽。
## 以服务器身份执行（不依赖 @s）
##
# 总人数在 hideseek/starting/ranteam 里统计到 hide.n
scoreboard players operation hide.enabledcnt board = hide.n board
scoreboard players set 12 temp 12
scoreboard players operation hide.enabledcnt board /= 12 temp
scoreboard players add hide.enabledcnt board 3
execute if score hide.enabledcnt board matches 7.. run scoreboard players set hide.enabledcnt board 6
# 手动节点数量：hideseek.settings.nodes state 为 3..6 时覆盖自动结果
execute if score hideseek.settings.nodes state matches 3..6 run scoreboard players operation hide.enabledcnt board = hideseek.settings.nodes state

scoreboard players set hide.e1 board 0
scoreboard players set hide.e2 board 0
scoreboard players set hide.e3 board 0
scoreboard players set hide.e4 board 0
scoreboard players set hide.e5 board 0
scoreboard players set hide.e6 board 0
scoreboard players set hide.chosen board 0
execute if score hide.enabledcnt board matches 6.. run function hideseek/node/select_all
execute if score hide.enabledcnt board matches 3..5 run function hideseek/node/select_random

# 节点进度 / 点亮 / 拆除记录清零
scoreboard players set hide.litcnt board 0
scoreboard players set hide.lithold board -1
scoreboard players set hide.litlock board 0
scoreboard players set hide.nodehint board 0
scoreboard players set hide.n1 board 0
scoreboard players set hide.n2 board 0
scoreboard players set hide.n3 board 0
scoreboard players set hide.n4 board 0
scoreboard players set hide.n5 board 0
scoreboard players set hide.n6 board 0
scoreboard players set hide.l1 board 0
scoreboard players set hide.l2 board 0
scoreboard players set hide.l3 board 0
scoreboard players set hide.l4 board 0
scoreboard players set hide.l5 board 0
scoreboard players set hide.l6 board 0
scoreboard players set hide.h1 board 0
scoreboard players set hide.h2 board 0
scoreboard players set hide.h3 board 0
scoreboard players set hide.h4 board 0
scoreboard players set hide.h5 board 0
scoreboard players set hide.h6 board 0
scoreboard players set hide.dm1 board 0
scoreboard players set hide.dm2 board 0
scoreboard players set hide.dm3 board 0
scoreboard players set hide.dm4 board 0
scoreboard players set hide.dm5 board 0
scoreboard players set hide.dm6 board 0
