##
## 洞洞墙：临时调试速度到期，恢复原速度
##
scoreboard players set hole.temp.active board 0
scoreboard players set hole.temp.left board 0
scoreboard players operation hole.speed board = hole.temp.prev board
function minecraft:hole/speed/apply
tellraw @a[team=hole] ["§e[洞洞墙调试] 临时速度结束，恢复为 ",{"nbt":"hud.speed","storage":"minecraft:hole","interpret":true,"color":"yellow"}," 格/秒。"]
