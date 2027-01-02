##
## 抢尾巴：攻击结算（执行者为攻击者，已在本 tick 命中持尾玩家）
## 在被命中的受害者中找到距离最近的持尾且未保护者，转移尾巴
##
execute unless entity @s[team=tail_tag,gamemode=adventure] run return 0
tag @s add tail_tag.tmp.atk
execute at @s run tag @a[team=tail_tag,tag=tail_tag.hit.vic,tag=tail_tag.has,tag=!tail_tag.prot,tag=!tail_tag.tmp.atk,distance=..5,sort=nearest,limit=1] add tail_tag.hit.choose
execute if entity @a[team=tail_tag,tag=tail_tag.hit.choose] run function minecraft:tail_tag/combat/steal
tag @a[team=tail_tag,tag=tail_tag.hit.choose] remove tail_tag.hit.choose
tag @s remove tail_tag.tmp.atk
