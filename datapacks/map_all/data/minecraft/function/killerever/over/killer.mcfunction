##
## 密室杀手：杀手胜利
##
tellraw @a ["§b§l密室杀手 ＞ §a获胜队伍：§c杀手"]
title @a[team=play.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=play.killer] subtitle ["\u00a7c杀手胜利"]
title @a[team=wait.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=wait.killer] subtitle ["\u00a7c杀手胜利"]
title @a[team=play.killer,tag=killer.killer] title ["\u00a76你赢了！"]
# 获胜阵营基础分（杀手阵营 3 分；存活 1 分在 over/award 里追加）
scoreboard players set @a[team=play.killer,tag=killer.killer] killer.points 3
function killerever/over
