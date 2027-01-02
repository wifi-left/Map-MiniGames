##
## 幽匿潜行：对局进行中的每秒刷新（宝石 / 物资箱 / 随机怪物 / HUD）
##

# 宝石点每 15 秒补充（仅活跃点、每点最多 1 颗）
scoreboard players remove sculk.gem.t board 1
execute if score sculk.gem.t board matches ..0 run function minecraft:sculk/gem/refill
execute if score sculk.gem.t board matches ..0 run scoreboard players operation sculk.gem.t board = sculk.cfg.gem_interval board

# 物资箱冷却与刷新
function minecraft:sculk/chest/tick

# 随机怪物数量检查与补充
scoreboard players remove sculk.mob.t board 1
execute if score sculk.mob.t board matches ..0 run function minecraft:sculk/mob/refill
execute if score sculk.mob.t board matches ..0 run scoreboard players operation sculk.mob.t board = sculk.cfg.mob_interval board

# 玩家 HUD
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure] run title @s actionbar [{"text":"宝石 ","color":"aqua"},{"score":{"name":"@s","objective":"sculk.gems"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"sculk.cfg.gem_need","objective":"board"},"color":"aqua"},{"text":" | 剩余 ","color":"gray"},{"score":{"name":"sculk.time","objective":"board"},"color":"red"},{"text":"s | 已逃离 ","color":"gray"},{"score":{"name":"sculk.escaped_count","objective":"board"},"color":"green"}]
execute as @a[team=sculk,scores={sculk.gems=0..},tag=sculk.escaped] run title @s actionbar [{"text":"已逃离（第 ","color":"green"},{"score":{"name":"@s","objective":"sculk.order"},"color":"yellow"},{"text":" 名）| 剩余 ","color":"green"},{"score":{"name":"sculk.time","objective":"board"},"color":"red"},{"text":"s","color":"green"}]
execute as @a[team=sculk,scores={sculk.gems=0..},tag=sculk.dead] run function minecraft:sculk/death/hud_update
execute as @a[team=sculk,scores={sculk.gems=0..},tag=sculk.dead] run title @s actionbar [{"text":"你已倒下，","color":"red"},{"score":{"name":"@s","objective":"sculk.respawn_sec"},"color":"yellow"},{"text":" 秒后在起点复活","color":"gray"}]

# 全员逃离则立即结束
execute if score sculk.state state matches 3..99 unless entity @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped] run function minecraft:sculk/over/over
