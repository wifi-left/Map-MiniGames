##
## 密室杀手：平局
##
tellraw @a ["§b§l密室杀手 ＞ §6平局！游戏结束！"]
title @a[team=play.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=play.killer] subtitle ["\u00a76平局"]
title @a[team=wait.killer] title ["\u00a7c\u00a7l游戏结束"]
title @a[team=wait.killer] subtitle ["\u00a76平局"]
function killerever/over
