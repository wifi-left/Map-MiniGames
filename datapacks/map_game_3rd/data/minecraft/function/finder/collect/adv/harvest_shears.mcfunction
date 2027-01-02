##
## 采蜜大作战：使用剪刀采蜜触发（进度：item_used_on_block）
## 剪刀耐久由物品自带 max_damage/damage 记录，原版交互时自动扣除，耐久归零自动损坏
##
advancement revoke @s only finder/collect/harvest_shears
execute unless score finder.state state matches 3..99 run return 0
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},gamemode=adventure,tag=!finder.dead] run return 0
scoreboard players set finder.harv.ok board 0
function minecraft:finder/collect/harvest
