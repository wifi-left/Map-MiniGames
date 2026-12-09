##
## 躲猫猫：分队（猎人数量 = clamp(round(总人数 × 0.15), 1, 10)，至少留 1 个动物）
## 以服务器身份执行
##
scoreboard players operation hide.needhun board = hide.n board
scoreboard players set 15 temp 15
scoreboard players operation hide.needhun board *= 15 temp
scoreboard players add hide.needhun board 50
scoreboard players set 100 temp 100
scoreboard players operation hide.needhun board /= 100 temp
execute if score hide.needhun board matches ..0 run scoreboard players set hide.needhun board 1
execute if score hide.needhun board matches 11.. run scoreboard players set hide.needhun board 10
# 手动猎人数量：hideseek.settings.hunter state 为 1..15 时覆盖自动结果
execute if score hideseek.settings.hunter state matches 1.. run scoreboard players operation hide.needhun board = hideseek.settings.hunter state
# 至少保留 1 个躲藏者
scoreboard players operation hide.temp board = hide.n board
scoreboard players remove hide.temp board 1
execute if score hide.needhun board > hide.temp board run scoreboard players operation hide.needhun board = hide.temp board
execute if score hide.needhun board matches ..0 run scoreboard players set hide.needhun board 1
function hideseek/roles/pick
team join hide.play.ani @a[team=hide.wait,gamemode=adventure]
execute as @a[team=hide.play.ani,gamemode=adventure] run function hideseek/starting/joinani
execute as @a[team=hide.play.hun,gamemode=adventure] run function hideseek/starting/joinhun
