##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# setblock 121 120 60 minecraft:air
# /data get entity @s RootVehicle
# execute positioned 122 120 59 as @e[tag=lobby.car,type=minecart,distance=3..] run function lobby/car/detectdie
function o_f_tick
# execute positioned 122 120 59 as @e[tag=lobby.car,type=minecart,distance=..3] run function lobby/car/detectgo
execute if score disaster.snow.state state matches 1.. in airworld run function minecraft:disaster/snow/1_4_tick

execute if score boom.state state matches 1.. run function minecraft:bomb/second
bossbar set minecraft:boom players @a[team=boom]


tag @a[tag=bw.player] remove bw.player

tag @a[team=bw.blue] add bw.player
tag @a[team=bw.green] add bw.player
tag @a[team=bw.yellow] add bw.player
tag @a[team=bw.red] add bw.player
tag @a[team=bw.orange] add bw.player
tag @a[team=bw.black] add bw.player
tag @a[team=bw.white] add bw.player
tag @a[team=bw.pink] add bw.player
tag @a[team=bw.wait] add bw.player

execute if entity @a[tag=bw.player] run function minecraft:bedwars/second
execute unless entity @a[tag=bw.player] unless score bw.state state matches 0 run function minecraft:bedwars/second

execute if entity @a[tag=parkouring,team=lobby] run function minecraft:npark/second
execute if entity @a[team=parkour] run function minecraft:lpark/second
execute if entity @a[tag=mazing,team=lobby] run function minecraft:maze/second
execute if score color.state state matches 1.. run function minecraft:color/second
execute if score hotpot.state state matches 1.. run function minecraft:hotpotever/second
function minecraft:job_pvp/second
effect give @a[team=play.snow] minecraft:night_vision 20 25 true
execute if score zombie.state state matches 1.. run function minecraft:zombieever/second

execute if score killer.state state matches 1.. run function minecraft:killerever/second
execute if score duel.state state matches 1.. run function minecraft:duel/second


execute if score pillar.state state matches 1.. in airworld run function minecraft:pillar/second

execute if score sneak.state state matches 1.. run function sneak/second
execute if score pacman.state state matches 1.. run function pacman/second



execute if score workshop.state state matches 1.. in overworld run function minecraft:workshop/second
# 兽圈争霸：每秒逻辑（准备倒计时、阶段倒计时 HUD、抗性保护与结算）
execute if score ranch.state state matches 1.. in overworld run function minecraft:ranch/second
execute if score sculk.state state matches 1.. in overworld run function minecraft:sculk/second
# 阳光守卫战：每秒逻辑（准备/战斗倒计时、被动资源、HUD、保护与快捷栏补齐）
execute if score sunward.state state matches 1.. in overworld run function minecraft:sunward/second
# 掉落：每秒逻辑（准备倒计时、对局 HUD、抗性保护与水池计时）
execute if score platform_drop.state state matches 1.. in overworld run function minecraft:platform_drop/second
# 抢尾巴：每秒逻辑（准备倒计时、持有时间计分、抗性保护与 HUD）
execute if score tail_tag.state state matches 1.. in overworld run function minecraft:tail_tag/second
# 记忆配对：每秒逻辑（准备/亮牌/对局倒计时、HUD、保护与孤立锁定清理）
execute if score memory.state state matches 1.. in overworld run function minecraft:memory/second
# 打地鼠：每秒逻辑（准备/对局倒计时、生成加速、HUD、保护与结算）
execute if score whack.state state matches 1.. in overworld run function minecraft:whack/second
# 洞洞墙：每秒逻辑（准备/对局倒计时、HUD、保护与结算）
execute if score hole.state state matches 1.. in overworld run function minecraft:hole/second
