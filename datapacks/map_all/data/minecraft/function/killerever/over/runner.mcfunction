##
## 密室杀手：平民阵营胜利
##
tellraw @a ["§b§l密室杀手 ＞ §a获胜队伍：§d平民阵营"]
title @a[team=play.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=play.killer] subtitle ["\u00a7a平民阵营胜利"]
title @a[team=wait.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=wait.killer] subtitle ["\u00a7a平民阵营胜利"]
title @a[team=play.killer,tag=!killer.killer] title ["\u00a76你赢了！"]
# 获胜阵营基础分（存活/击杀杀手分在 over/award 里追加）
scoreboard players set @a[team=play.killer,tag=!killer.killer] killer.points 2
function killerever/over
