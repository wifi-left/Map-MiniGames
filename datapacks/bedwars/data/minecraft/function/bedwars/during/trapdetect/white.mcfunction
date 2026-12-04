#取消陷阱
execute as @a[distance=12..,tag=bw.play,gamemode=adventure,team=!bw.white,tag=bw.triggeredtrap] run tag @s remove bw.triggeredtrap
# 检测有没有陷阱
execute unless score bw.white.trap.1 board matches 1.. run return fail
# 有陷阱：
execute as @a[distance=..8,tag=bw.play,gamemode=adventure,team=!bw.white,tag=!bw.triggeredtrap,tag=!bw.milk] run function minecraft:bedwars/during/trigger_trap/white
