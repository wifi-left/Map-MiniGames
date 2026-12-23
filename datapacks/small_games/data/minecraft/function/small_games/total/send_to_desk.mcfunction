execute if score desk.state state matches 1.. run tellraw @s ["§c无法在桌游开始时启动此游戏：它们是冲突的。"]
execute if score desk.state state matches 1.. run playsound entity.player.teleport player @s ~ ~ ~ 1 0 1
execute if score desk.state state matches 1.. run return fail

# 桌游模式：对已由 total/start 转入 play.total 的玩家执行商贾加入流程并开局
execute as @a[tag=play.total] run function merchant/join

function merchant/start
