## 执行者 = 影子标记；还在雪球上骑着时不动，脱落后立即在当前位置结算染色
execute if entity @s[tag=colorstorm.shadow.riding] run return 0
execute at @s positioned ~ 7 ~ run function minecraft:colorstorm/paint_center
