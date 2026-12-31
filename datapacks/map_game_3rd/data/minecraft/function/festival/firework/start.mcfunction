##
## 节日游戏：元旦·烟花大战 开局（每人生效一次）
## 烟花大战为同队个人混战，需要开启 friendlyFire 才能造成烟花伤害；结算/清理时恢复 false
##
team modify festival friendlyFire true
execute as @a[tag=festival.play,gamemode=adventure] run function minecraft:festival/firework/give_kit
