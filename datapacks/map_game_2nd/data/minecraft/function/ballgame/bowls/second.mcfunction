# 室内滚球：每秒 HUD
scoreboard players operation bowl.sec board = bowl.timer board
scoreboard players add bowl.sec board 19
scoreboard players operation bowl.sec board /= bowl.c20 board

execute if score bowl.phase board matches 1 run title @a[team=ballgame] actionbar ["\u00a76室内滚球 \u00a78| \u00a7e准度赛即将开始 \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as \u00a7e后开始"]
execute if score bowl.phase board matches 2 run title @a[team=ballgame] actionbar ["\u00a76准度赛 \u00a78| \u00a7e当前：",{"selector":"@a[tag=bowl.current,limit=1]"}," \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as \u00a78| \u00a7b你的次序：",{"score":{"name":"@s","objective":"bowl.order"},"color":"gold"}]
execute if score bowl.phase board matches 3 run title @a[team=ballgame] actionbar ["\u00a76准度赛 \u00a78| \u00a7e",{"selector":"@a[tag=bowl.current,limit=1]"},"\u00a7e 已击出 \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as 内停稳"]
execute if score bowl.phase board matches 4 run title @a[team=ballgame] actionbar ["\u00a76第 ",{"score":{"name":"bowl.round","objective":"board"},"color":"gold"},"\u00a76 轮·第 ",{"score":{"name":"bowl.pass","objective":"board"},"color":"gold"},"\u00a76 球 \u00a78| \u00a7e当前：",{"selector":"@a[tag=bowl.current,limit=1]"}," \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as \u00a78| \u00a7b你的得分：",{"score":{"name":"@s","objective":"bowl.score"},"color":"aqua"}]
execute if score bowl.phase board matches 5 run title @a[team=ballgame] actionbar ["\u00a76第 ",{"score":{"name":"bowl.round","objective":"board"},"color":"gold"},"\u00a76 轮·第 ",{"score":{"name":"bowl.pass","objective":"board"},"color":"gold"},"\u00a76 球 \u00a78| \u00a7e等待球停稳 \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as \u00a78| \u00a7b你的得分：",{"score":{"name":"@s","objective":"bowl.score"},"color":"aqua"}]
execute if score bowl.phase board matches 6 run title @a[team=ballgame] actionbar ["\u00a76室内滚球 \u00a78| \u00a7e即将继续 \u00a78| \u00a7a",{"score":{"name":"bowl.sec","objective":"board"},"color":"aqua"},"\u00a7as"]
