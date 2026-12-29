##
## 洞洞墙：每 tick 逻辑（由 map_main/main 在 hole.state 1.. 时调用）
##
execute unless score hole.state state matches 1..100 run return 0

# 准备/对局阶段无人参与：提前结算
execute if score hole.state state matches 2..3 unless entity @a[tag=hole.play] run return run function minecraft:hole/over/over

# 仅对局进行中（状态 3）执行玩法逻辑
execute unless score hole.state state matches 3 run return 0

# 保护计时逐 tick 递减（30 刻 = 1.5 秒）
scoreboard players remove @a[tag=hole.play,scores={number=1..}] number 1

# 墙体平滑前进；越过终点则开始下一轮
function minecraft:hole/wall/move
execute if score hole.wall.z board >= hole.cfg.wall_end board run return run function minecraft:hole/round/start

# 撞墙判定（区域判定兜底：展示实体只负责显示，命中由墙格实心标记判定）
execute as @a[tag=hole.play,gamemode=adventure] at @s run function minecraft:hole/hit_check

# 掉落判定：离开平台区域（含掉到岩浆块上方）扣 1 命
execute in minecraft:overworld as @a[tag=hole.play,gamemode=adventure] at @s unless entity @s[x=-730,y=-54,z=275,dx=8,dy=60,dz=9] run function minecraft:hole/hit

# 统计存活人数；只剩 1 人（或无人）立即结算
scoreboard players set hole.alive board 0
execute as @a[tag=hole.play,gamemode=adventure] run scoreboard players add hole.alive board 1
execute if score hole.alive board matches ..1 run return run function minecraft:hole/over/over
