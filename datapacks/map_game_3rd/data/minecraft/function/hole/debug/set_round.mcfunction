##
## 洞洞墙：调试设置当前轮次并重建本轮（对局进行中，执行者为命令源/玩家）
## 用法：/function hole/debug/set_round {round:3}
##
execute unless score hole.state state matches 3 run return run tellraw @s ["§c[洞洞墙调试] 仅对局进行中（state=3）可设置轮次。"]
$scoreboard players set hole.round board $(round)
execute if score hole.round board matches ..0 run scoreboard players set hole.round board 1
function minecraft:hole/round/begin
tellraw @s ["§a[洞洞墙调试] 当前轮次已设为 ",{"score":{"name":"hole.round","objective":"board"}},"，已重建本轮墙体与速度。"]
