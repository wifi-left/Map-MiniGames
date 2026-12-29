##
## 洞洞墙：调试设置玩家剩余生命（执行者为玩家）
## 用法：/execute as <玩家> run function hole/debug/set_lives {lives:2}
##
$scoreboard players set hole.set.lives board $(lives)
scoreboard players set hole.dbg.valid temp 0
execute if score hole.set.lives board matches 0..3 run scoreboard players set hole.dbg.valid temp 1
execute if score hole.dbg.valid temp matches 0 run return run tellraw @s ["§c[洞洞墙调试] 生命必须是 0..3。"]
tag @s remove hole.life1
tag @s remove hole.life2
tag @s remove hole.life3
tag @s remove hole.out
tag @s remove hole.hit1
tag @s remove hole.hit2
tag @s remove hole.hit3
scoreboard players set @s number 0
execute if score hole.set.lives board matches 3 run tag @s add hole.life3
execute if score hole.set.lives board matches 2 run tag @s add hole.life2
execute if score hole.set.lives board matches 1 run tag @s add hole.life1
execute if score hole.set.lives board matches 0 run function minecraft:hole/eliminate
execute if score hole.set.lives board matches 1..3 run tag @s add hole.play
execute if score hole.set.lives board matches 1..3 run gamemode adventure @s
execute if score hole.set.lives board matches 1..3 run return run tellraw @s ["§a[洞洞墙调试] 剩余生命已设为 ",{"score":{"name":"hole.set.lives","objective":"board"}},"。"]
tellraw @s ["§a[洞洞墙调试] 已设为淘汰（0 命旁观）。"]
