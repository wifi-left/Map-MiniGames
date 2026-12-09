##
## 躲猫猫：设置默认值（由 setup 调用）
## map   0=随机 1=庄园 2=洞窟 3=雪山
## hunter 0=自动 1..15=手动猎人数量
## nodes  0=自动 3..6=手动节点数量
##
execute unless score hideseek.settings.map state matches 0..3 run scoreboard players set hideseek.settings.map state 0
execute unless score hideseek.settings.hunter state matches 0..15 run scoreboard players set hideseek.settings.hunter state 0
execute unless score hideseek.settings.nodes state matches 0..6 run scoreboard players set hideseek.settings.nodes state 0
execute if score hideseek.settings.nodes state matches 1..2 run scoreboard players set hideseek.settings.nodes state 0
