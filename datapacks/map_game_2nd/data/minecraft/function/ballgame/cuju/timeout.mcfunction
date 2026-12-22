# 蹴鞠：比赛时间到，按比分结算
tellraw @a[team=ballgame] ["\n\u00a76时间到！\n"]
return run function minecraft:ballgame/actions/football/calc_win