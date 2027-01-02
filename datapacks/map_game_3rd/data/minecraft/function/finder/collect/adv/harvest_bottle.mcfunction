##
## 采蜜大作战：使用玻璃瓶采蜜触发（进度：item_used_on_block）
##
advancement revoke @s only finder/collect/harvest_bottle
execute unless score finder.state state matches 3..99 run return 0
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},gamemode=adventure,tag=!finder.dead] run return 0
scoreboard players set finder.harv.ok board 0
function minecraft:finder/collect/harvest
