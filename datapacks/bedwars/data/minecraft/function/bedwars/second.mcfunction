##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
##
execute if score bw.state state matches 1.. run function minecraft:bedwars/testforover


## 防止重置的时候出现问题
execute if score bw.state state matches -1 run function bedwars/testforreset
execute if score bw.state state matches -3..-2 run function bedwars/wait_start
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=1}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a7c红队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=2}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a79蓝队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=3}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a7e黄队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=4}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a7a绿队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=5}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a76橙队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=6}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a70黑队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=7}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a7f白队"]
execute unless score bw.custom_team board matches 1 if score bw.state state matches -3..0 run title @a[team=bw.wait,scores={bw.team=8}] actionbar ["\u00a7b\u00a7l您选择的队伍：\u00a7d粉队"]
#

## 对局内每秒逻辑：只在开局后执行，起床大厅 / 倒计时 / 重置中不再空转
## （原先实体扫描、整店补货、19 万格 fill 每秒都会跑，是起床大厅 MSPT 升高的主要原因）
execute if score bw.state state matches 1.. run function minecraft:bedwars/second_game
