##
## 阳光守卫战：开始/切换到当前轮的准备阶段（15 秒，单位冻结）
##
function minecraft:sunward/cleanup/world

# 无参与者直接中止
execute unless entity @a[tag=sunward.play] run return run function minecraft:sunward/abort

# 重置状态、资源、核心与计时
scoreboard players set sunward.state state 2
execute store result score sunward.time board run scoreboard players get sunward.cfg.prep board
scoreboard players operation sunward.sun state = sunward.cfg.start board
scoreboard players operation sunward.corrupt state = sunward.cfg.start board
scoreboard players set sunward.atk.acc board 0
scoreboard players set sunward.atk.devacc board 0
scoreboard players set sunward.def.acc board 0
scoreboard players set sunward.zcount board 0
scoreboard players operation sunward.core.max state = sunward.basehp board
scoreboard players operation sunward.core.hp state = sunward.core.max state

# 本轮攻防身份（第 1 轮红守蓝攻；第 2 轮蓝守红攻）
function minecraft:sunward/team/roles

# 生成本轮实体
function minecraft:sunward/core/spawn
function minecraft:sunward/tower/spawn_sites
function minecraft:sunward/zone/spawn

# 参与者准备；旁观者回到旁观位
execute as @a[tag=sunward.play] run function minecraft:sunward/player/prepare
execute in minecraft:overworld run tp @a[team=sunward,tag=!sunward.play] -648 -10 79 180 90

# 标题与说明
title @a[team=sunward] title {text:"阳光守卫战",color:"aqua",bold:true}
title @a[team=sunward] subtitle [{text:"第 "},{"score":{"name":"sunward.round","objective":"board"}},{text:" 轮 · 准备 "},{"score":{"name":"sunward.cfg.prep","objective":"board"}},{text:" 秒（单位冻结）"}]
tellraw @a[team=sunward] ["\n ",{"bold":true,"color":"aqua","text":"阳光守卫战"},"§7 — §e第 ",{"score":{"name":"sunward.round","objective":"board"}},"§7 轮准备阶段（",{"score":{"name":"sunward.cfg.prep","objective":"board"},"color":"yellow"}," 秒，所有装置/僵尸冻结）\n§7 防守方：使用§a阳光§7放置/升级装置保护核心；进攻方：使用§d腐化能量§7在 3 个绿宝石召唤区召唤僵尸。\n"]
execute if score sunward.round board matches 1 as @a[tag=sunward.def] run tellraw @s ["§6[防守方]§a 你们是§c红队§r：右键空置金矿塔位放置装置，右键装置打开升级/拆除对话，潜行+手持铲子右键直接拆除。"]
execute if score sunward.round board matches 1 as @a[tag=sunward.atk] run tellraw @s ["§c[进攻方]§d 你们是§9蓝队§r：右键任意绿宝石召唤区召唤僵尸推进。"]
execute if score sunward.round board matches 2 as @a[tag=sunward.def] run tellraw @s ["§6[防守方]§a 攻防互换！你们是§9蓝队§r。"]
execute if score sunward.round board matches 2 as @a[tag=sunward.atk] run tellraw @s ["§c[进攻方]§d 攻防互换！你们是§c红队§r。"]

# 立即刷新 HUD 与能量经验等级
function minecraft:sunward/game/hud
