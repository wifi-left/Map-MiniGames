##
## 工坊大师：右键展示台打开详情面板（玩家执行；准备与波次进行中可查看）
##
execute unless score workshop.state state matches 2..3 run return 0
execute unless entity @s[tag=workshop.session] run return 0
playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute if score workshop.cfg.bingo board matches 1 run return run function workshop/bingo/panel
function workshop/view/normal_panel
