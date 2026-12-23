## 商贾传奇：已达到目标金币但尚未玩够一半随机小游戏时的提示（每局一次）
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC] if score @s merchant.coin = merchant.win.best board run tellraw @a[tag=play.total] ["\n",{text:"[商贾传奇]",color:gold,bold:true}," ",{selector:"@s",color:yellow}," §e已达到目标金币，但还需至少玩过一半随机小游戏后才能结算！\n"]
scoreboard players set merchant.win.remind board 1
