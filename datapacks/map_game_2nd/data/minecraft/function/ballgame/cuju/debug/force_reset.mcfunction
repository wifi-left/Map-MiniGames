# 蹴鞠调试：强制重置当前球（回到发球倒计时）
execute unless score ballgame.type board matches 3 run return 0
function minecraft:ballgame/cuju/reset_after_goal
tellraw @s ["\u00a7a[调试] 已重置当前球并回到出生点"]