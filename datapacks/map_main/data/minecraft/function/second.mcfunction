##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players set tick tick 0

scoreboard players add tick2 tick 1
execute if score tick2 tick matches 4.. run function minecraft:tsecond
scoreboard players add tick3 tick 1
execute if score tick3 tick matches 10.. run function minecraft:ttsecond
effect give @a[team=play.color] resistance 2 25 true
effect give @a[team=wait.color] resistance 2 25 true
effect give @a[team=wait.killer] resistance 2 25 true

execute as @a[team=golf,gamemode=survival] run scoreboard players set @s hub 1

function minecraft:snow/second

effect give @a[team=wait.endwolf] resistance 1 25 true

execute store result bossbar minecraft:live value run scoreboard players get live.time live.all
execute if score live.state state matches 1..1 run scoreboard players add live.time live.all 1

execute if score park.state state matches 1.. in parkourworld run function minecraft:parkourrace/second
execute if score pw.state state matches 1.. run function minecraft:poolwar/second

execute as @e[tag=block_entity] run data merge entity @s {Time:100}

execute as @e[type=minecart,tag=lobby.car] at @s if block ~ ~ ~ lava run kill @s


## Car
# execute as @e[tag=lobby.car.start] at @s unless entity @e[tag=lobby.car,type=!player,distance=0..1] run function lobby/spawncar
# execute as @e[tag=lobby.car.end] at @s run kill @e[tag=lobby.car,type=!player,distance=0..3]
effect give @a[team=wait.sur] resistance 2 25 true
effect give @a[team=boom] resistance 2 25 true
execute if score golf.state state matches 1.. in golfworld run function golf/second
execute if score sur.state state matches 1.. in airworld run function surgame:second
effect give @a[team=boat] resistance 3 25 true


execute as @e[type=area_effect_cloud,tag=lobby] at @s run data merge entity @s {Duration:2147483647,Age:0}

# function foodparty:second

function dev/second

# 盲盒拍卖会：每秒逻辑（含等待区安全效果）
execute in overworld run function minecraft:auction/second
# 商贾传奇：每秒逻辑（棋盘在 lobby，仅活跃时执行）
execute in lobby if score merchant.state state matches 1..99 run function minecraft:merchant/second
# 节奏回响：每秒逻辑（准备倒计时 HUD / 旁观提示 / 安全保护）
execute if score rhythm.state state matches 1.. in overworld run function minecraft:rhythm/second
# 方块扫雷：每秒逻辑（准备/过渡/回合倒计时 HUD 与安全保护）
execute if score sweeper.state state matches 1.. in overworld run function minecraft:sweeper/second
# 方块问答王：每秒逻辑（准备/答题/结算 HUD 与安全保护）
execute if score quizzer.state state matches 1.. in overworld run function minecraft:quizzer/second
# 蓝图筑造：每秒逻辑（准备/过渡/波次倒计时 HUD、急迫 IV 与安全保护）
execute if score blueprint.state state matches 1.. in overworld run function minecraft:blueprint/second
execute if score workshop.state state matches 1.. in overworld run function minecraft:workshop/second
# 兽圈争霸：每秒逻辑（准备倒计时、阶段倒计时 HUD、抗性保护与结算）
execute if score ranch.state state matches 1.. in overworld run function minecraft:ranch/second
execute if score sculk.state state matches 1.. in overworld run function minecraft:sculk/second
# 掉落：每秒逻辑（准备倒计时、对局 HUD、抗性保护与水池计时）
execute if score platform_drop.state state matches 1.. in overworld run function minecraft:platform_drop/second
# 组队（/trigger team）：邀请有效期用的秒表，每秒 +1（不要重置，跨重载持续）
scoreboard players add team.clock board 1

# 组队（/trigger team）：每秒调用一次，内部按 team.sweep 分频，每 10 秒才真正清理一轮邀请
function minecraft:team/sweep
# 阳光守卫战：每秒逻辑（准备/战斗倒计时、被动资源、HUD、保护与快捷栏补齐）
execute if score sunward.state state matches 1.. in overworld run function minecraft:sunward/second
