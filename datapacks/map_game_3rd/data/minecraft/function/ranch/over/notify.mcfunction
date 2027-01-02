##
## 兽圈争霸：整场结算提示（执行者=玩家）
##
execute if score ranch.win.red board matches 1 run title @s title {text:"红队获胜！",color:"red",bold:true}
execute if score ranch.win.blue board matches 1 run title @s title {text:"蓝队获胜！",color:"blue",bold:true}
execute if score ranch.win.draw board matches 1 run title @s title {text:"平局！",color:"gold",bold:true}
title @s subtitle {text:"兽圈争霸",color:"aqua"}
tellraw @s ["§6[兽圈争霸] §7本局捕获：§c红 ",{"score":{"name":"ranch.captured.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.captured.blue","objective":"board"}}," §7| 最终存活：§c红 ",{"score":{"name":"ranch.alive.red","objective":"board"}}," §9蓝 ",{"score":{"name":"ranch.alive.blue","objective":"board"}}]
tellraw @s ["§e你将在 §c5s §e后返回等候大厅。"]
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1 1
