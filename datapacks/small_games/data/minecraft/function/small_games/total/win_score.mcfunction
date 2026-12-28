# 不要在外层判断tag=play.total，以便非小游戏派对时调试模式下可以清晰看到是否得分。
$execute unless entity @s[tag=play.total] if score GENERAL.dev_mode board matches 1 run tellraw @a ["\n",{text:"[调试]",color:gold,bold:true}," ",{selector:"@s",color:yellow,bold:false},{text:" 能获得 ",color:aqua},{text:"$(score)",color:yellow},{text:" 积分",color:aqua},"\n"]
execute unless entity @s[tag=play.total] run return fail

## 商贾嵌套小游戏：得分按 100 金币/分兑换为商贾金币，不写入 score
scoreboard players set merchant.win.mul temp 100
$execute if score merchant.minigame state matches 1 run scoreboard players set merchant.win.score temp $(score)
execute if score merchant.minigame state matches 1 run scoreboard players operation merchant.win.score temp *= merchant.win.mul temp
execute if score merchant.minigame state matches 1 run scoreboard players operation @s merchant.coin += merchant.win.score temp
execute if score merchant.minigame state matches 1 run function minecraft:merchant/player/clamp_coin
execute if score merchant.minigame state matches 1 run tellraw @a[tag=play.total] ["\n",{text:"[金币]",color:gold,bold:true}," ",{selector:"@s",color:yellow,bold:false},{text:" 在这一局游戏中获得 ",color:aqua},{score:{objective:"temp",name:"merchant.win.score"},color:yellow},{text:" 金币",color:aqua},"\n"]
execute if score merchant.minigame state matches 1 run title @s actionbar [{text:"恭喜你在这一局游戏中获得 ",color:aqua},{score:{objective:"temp",name:"merchant.win.score"},color:yellow},{text:" 金币",color:aqua}]

## 其他模式：保持原有 score 累计
$execute unless score merchant.minigame state matches 1 run scoreboard players add @s score $(score)
$execute unless score merchant.minigame state matches 1 run tellraw @a[tag=play.total] ["\n",{text:"[得分]",color:gold,bold:true}," ",{selector:"@s",color:yellow,bold:false},{text:" 在这一局游戏中获得 ",color:aqua},{text:"$(score)",color:yellow},{text:" 分",color:aqua},"\n"]
$execute unless score merchant.minigame state matches 1 run title @s actionbar [{text:"恭喜你在这一局游戏中获得 ",color:aqua},{text:"$(score)",color:yellow},{text:" 分",color:aqua}]
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 0 1
