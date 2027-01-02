##
## 采蜜大作战：玩家被玩家命中（进度触发，执行者为受害者）
##
advancement revoke @s only finder/collect/pvp_hurt
execute unless score finder.state state matches 3..99 run return 0
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,gamemode=adventure] run return 0
tag @s add finder.hit.vic
