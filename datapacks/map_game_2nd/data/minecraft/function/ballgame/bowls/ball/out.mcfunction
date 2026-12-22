# 正式轮次玩家球出界或掉落：判定无效并移除
tellraw @a[team=ballgame] ["\u00a7c玩家球出界，已判定无效。"]
execute at @s run kill @e[type=text_display,tag=bowl.label,distance=..2]
kill @s
