##
## 采蜜大作战：调试设置模式
## 用法：/function finder/collect/debug/set_mode {mode:1}
##
$scoreboard players set finder.mode board $(mode)
execute unless score finder.mode board matches 0 unless score finder.mode board matches 1 run scoreboard players set finder.mode board 0
tellraw @s ["§a[收集类游戏调试] 模式已设为 ",{"score":{"name":"finder.mode","objective":"board"}},"（0 彩蛋猎人 / 1 采蜜大作战）。"]
