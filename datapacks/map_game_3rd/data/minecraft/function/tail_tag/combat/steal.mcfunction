##
## 抢尾巴：转移尾巴（执行者为攻击者，tail_tag.hit.choose 为被抢者）
##
execute as @a[team=tail_tag,tag=tail_tag.hit.choose,limit=1] run function minecraft:tail_tag/combat/lose_tail
execute unless entity @s[tag=tail_tag.has] run function minecraft:tail_tag/tail/add
execute if entity @s[tag=tail_tag.has] at @s run particle minecraft:dust{color:16777045,scale:1.2} ~ ~1 ~ 0.3 0.3 0.3 0.02 20 normal
execute if entity @s[tag=tail_tag.has] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.4 1
