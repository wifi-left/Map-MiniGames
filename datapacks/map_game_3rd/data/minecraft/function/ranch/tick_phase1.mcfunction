##
## 兽圈争霸：阶段一每 tick 逻辑
##
# 全员掉线/离场时按现有捕获怪状态直接进入阶段二（避免卡局）
# say phase 1
execute unless entity @a[tag=ranch.play] run return run function minecraft:ranch/phase2/start

# 区域边界检查（越界怪物拉回生成点）
function minecraft:ranch/bounds/check_field

# 怪物进入捕获区判定 / 玩家掉入捕获区判定
function minecraft:ranch/capture/check_blue
function minecraft:ranch/capture/check_red

# 玩家击倒/保护倒计时
execute as @a[tag=ranch.play,tag=ranch.protect] run scoreboard players remove @s ranch.t 1
execute as @a[tag=ranch.play,tag=ranch.protect,scores={ranch.t=..0}] run tag @s remove ranch.protect
execute as @a[tag=ranch.play,tag=ranch.dead] run scoreboard players remove @s ranch.t 1
execute as @a[tag=ranch.play,tag=ranch.dead,team=ranch.red,scores={ranch.t=..0}] run function minecraft:ranch/combat/respawn
execute as @a[tag=ranch.play,tag=ranch.dead,team=ranch.blue,scores={ranch.t=..0}] run function minecraft:ranch/combat/respawn

# 武器丢失补发
execute as @a[tag=ranch.play,tag=!ranch.dead,gamemode=adventure] unless items entity @s minecraft:player_inventory minecraft:iron_sword run function minecraft:ranch/items/give_weapon
execute as @a[tag=ranch.play,tag=!ranch.dead,gamemode=adventure] unless items entity @s armor.chest minecraft:leather_chestplate[custom_data~{ranch_stealth:1}] run function minecraft:ranch/items/give_stealth_armor

# 清理区域内掉落物（投射物保留以免影响怪物远程攻击）
function minecraft:ranch/cleanup/kill_field_items

# 维持场上未捕获怪物数量：低于保底(min_mobs)时每 tick 自动补 1 只；其余时间按间隔补到上限(max_mobs)
scoreboard players set ranch.active.tmp temp 0
execute store result score ranch.active.tmp temp run execute if entity @e[tag=ranch.mob,tag=!ranch.mob.caught]
execute if score ranch.active.tmp temp < ranch.cfg.min_mobs board if score ranch.active.tmp temp < ranch.cfg.max_mobs board run function minecraft:ranch/spawn/one
execute if score ranch.spawn.t board matches 1.. run scoreboard players remove ranch.spawn.t board 1
execute if score ranch.spawn.t board matches ..0 if score ranch.active.tmp temp >= ranch.cfg.min_mobs board if score ranch.active.tmp temp < ranch.cfg.max_mobs board run function minecraft:ranch/spawn/tick
