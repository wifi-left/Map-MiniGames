##
## 阳光守卫战：本轮结束（核心被击破或时间耗尽）→ 记录结果并进入下一轮/结算
##
execute unless score sunward.state state matches 3 run return 0

# 记录本轮防守方核心剩余血量（核心生命不为负）
execute store result score #sunward.hp temp run scoreboard players get sunward.core.hp state
execute if score #sunward.hp temp matches ..-1 run scoreboard players set #sunward.hp temp 0
execute if score sunward.round board matches 1 run scoreboard players operation sunward.r1.defhp board = #sunward.hp temp
execute if score sunward.round board matches 2 run scoreboard players operation sunward.r2.defhp board = #sunward.hp temp

# 本轮核心被击破：记录破核心用时（秒）
execute if score #sunward.hp temp matches 0 run scoreboard players operation #sunward.elapsed temp = sunward.limit board
execute if score #sunward.hp temp matches 0 run scoreboard players operation #sunward.elapsed temp -= sunward.time board
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 1 run scoreboard players operation sunward.r1.break board = #sunward.elapsed temp
execute if score #sunward.hp temp matches 0 if score sunward.round board matches 2 run scoreboard players operation sunward.r2.break board = #sunward.elapsed temp

# 本轮结束播报
execute if score sunward.round board matches 1 run tellraw @a[team=sunward] ["§6◆ 第 1 轮结束！§7红队防守核心剩余：",{"score":{"name":"sunward.r1.defhp","objective":"board"}},"§7（蓝队累计进攻伤害：",{"score":{"name":"sunward.r1.dmg","objective":"board"}},"§7）"]
execute if score sunward.round board matches 2 run tellraw @a[team=sunward] ["§6◆ 第 2 轮结束！§7蓝队防守核心剩余：",{"score":{"name":"sunward.r2.defhp","objective":"board"}},"§7（红队累计进攻伤害：",{"score":{"name":"sunward.r2.dmg","objective":"board"}},"§7）"]

execute if score sunward.round board matches 1 run return run function minecraft:sunward/round/next
execute if score sunward.round board matches 2 run return run function minecraft:sunward/over/over
