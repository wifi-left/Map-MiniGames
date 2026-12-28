##
## 抢尾巴：场上至少保留 1 条尾巴（唯一持尾者离场/掉线时的兜底）
##
execute as @a[tag=tail_tag.play,gamemode=adventure,sort=random,limit=1] run function minecraft:tail_tag/tail/add
