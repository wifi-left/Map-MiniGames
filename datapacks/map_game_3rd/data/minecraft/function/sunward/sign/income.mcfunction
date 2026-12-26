##
## 阳光守卫战：被动收入设置告示牌（点击执行，执行位置为告示牌 ~ ~ ~）
## 循环 5/10/15/20/25/30（双方每秒均 +N，默认 5），仅管理员且仅空闲（state=0）可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sunward.state state matches 0 run return run tellraw @s ["§c阳光守卫战已开始，当前不能设置被动收入。"]
execute unless score sunward.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sunward.setting.tmp board = sunward.cfg.income board
execute if score sunward.setting.tmp board matches 5 run scoreboard players set sunward.cfg.income board 10
execute if score sunward.setting.tmp board matches 10 run scoreboard players set sunward.cfg.income board 15
execute if score sunward.setting.tmp board matches 15 run scoreboard players set sunward.cfg.income board 20
execute if score sunward.setting.tmp board matches 20 run scoreboard players set sunward.cfg.income board 25
execute if score sunward.setting.tmp board matches 25 run scoreboard players set sunward.cfg.income board 30
execute if score sunward.setting.tmp board matches 30 run scoreboard players set sunward.cfg.income board 5
execute unless score sunward.cfg.income board matches 5 unless score sunward.cfg.income board matches 10 unless score sunward.cfg.income board matches 15 unless score sunward.cfg.income board matches 20 unless score sunward.cfg.income board matches 25 unless score sunward.cfg.income board matches 30 run scoreboard players set sunward.cfg.income board 5

execute if score sunward.cfg.income board matches 5 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+5 攻+5","color":"green","bold":true}]
execute if score sunward.cfg.income board matches 10 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+10 攻+10","color":"green","bold":true}]
execute if score sunward.cfg.income board matches 15 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+15 攻+15","color":"green","bold":true}]
execute if score sunward.cfg.income board matches 20 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+20 攻+20","color":"green","bold":true}]
execute if score sunward.cfg.income board matches 25 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+25 攻+25","color":"green","bold":true}]
execute if score sunward.cfg.income board matches 30 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"守+30 攻+30","color":"green","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[阳光守卫战] 被动收入已设为双方每秒 +",{"score":{"name":"sunward.cfg.income","objective":"board"}},"（下一场生效）。"]
