## 商贾传奇：开局初始化（由小游戏派对桌游模式启动）
# 清理上一场调度与实体
schedule clear minecraft:merchant/over/tp
function minecraft:merchant/animation/dice_clean
execute in lobby run kill @e[type=text_display,tag=merchant.float]
execute in lobby as @e[tag=merchant.npc,type=armor_stand] run function minecraft:merchant/player/action/npc/die

# 游戏ID沿用小游戏派对分配的 ID
scoreboard players operation game.merchant globle.game = game.total globle.game

# 清理残留玩家标签
tag @a remove merchant.turn.now
tag @a remove merchant.win
tag @a remove merchant.no_mini
tag @a remove merchant.alive
tag @a remove merchant.pick
# 重置商贾状态与计分
scoreboard players reset * merchant.coin
scoreboard players set merchant.state state 1
scoreboard players set merchant.minigame state 0
scoreboard players set merchant.cycle state 0
scoreboard players set merchant.cycle.started state 0
scoreboard players set merchant.cycle.played state 0
scoreboard players set merchant.win.remind board 0
function minecraft:merchant/during/refresh_halfneed
scoreboard players set merchant.time board 6
scoreboard players set merchant.nowround order 0
scoreboard players set merchant.order order 0
scoreboard players set merchant.skip board 0
scoreboard players set merchant.jump.step board 0
scoreboard players set merchant.touzi.type board 0
scoreboard players set merchant.jump.waittime board 0
scoreboard players set merchant.roll.time board 0
scoreboard players set merchant.roll.next board 0
scoreboard players set merchant.roll.show board 0
scoreboard players set merchant.roll.rot board 0
scoreboard players set merchant.roll.m8 board 8
scoreboard players set merchant.roll.m2 board 2

# 队伍/标签：等待与游戏阶段都使用 play.total
tag @a[team=play.total] add play.total
tag @a[team=play.total] add merchant.player
scoreboard players operation @a[tag=merchant.player] globle.game = game.merchant globle.game

# 目标金币与人数
scoreboard players set merchant.target board 4000
scoreboard players set merchant.player tick 0
execute as @a[tag=merchant.player,gamemode=adventure,tag=!GLOBAL.SPEC] run scoreboard players add merchant.player tick 1
execute if score merchant.player tick matches 5.. run scoreboard players set merchant.target board 4000

# 提示与侧边栏（商贾进行中显示金币）
scoreboard objectives setdisplay sidebar.team.black merchant.coin
execute as @a[tag=merchant.player] run function minecraft:merchant/tips

# 重置存活/顺序/位置并分配随机顺序
tag @a[tag=merchant.player,gamemode=adventure,tag=!GLOBAL.SPEC] add merchant.alive
scoreboard players reset @a[tag=merchant.player] park.x
scoreboard players reset @a[tag=merchant.player] park.y
scoreboard players reset @a[tag=merchant.player] park.z
scoreboard players set @a[tag=merchant.player] order -1
scoreboard players set merchant.order order 0
execute as @a[tag=merchant.player,gamemode=adventure,tag=!GLOBAL.SPEC] run function minecraft:merchant/give_order
scoreboard players set @a[tag=merchant.player,gamemode=adventure,tag=!GLOBAL.SPEC] merchant.coin 1500
execute as @a[tag=merchant.player,gamemode=adventure,tag=!GLOBAL.SPEC] run tellraw @s ["§7你的游戏顺序是 [",{score:{name:"@s",objective:"order"},color:aqua},"§7]"]
# 所有参与者先旁观等待开局倒计时
gamemode spectator @a[tag=merchant.player]
execute in lobby run tp @a[tag=merchant.player] 60 50 -65 0 90
