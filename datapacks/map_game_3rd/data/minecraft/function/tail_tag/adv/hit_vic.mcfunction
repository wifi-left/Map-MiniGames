##
## 抢尾巴：玩家被玩家命中（进度触发，执行者为受害者）
## 仅当受害者当前持尾且未处于保护期时才打标记
##
advancement revoke @s only tail_tag/hit_vic
execute unless score tail_tag.state state matches 3..99 run return 0
execute unless entity @s[tag=tail_tag.play,gamemode=adventure,tag=tail_tag.has,tag=!tail_tag.prot] run return 0
tag @s add tail_tag.hit.vic
