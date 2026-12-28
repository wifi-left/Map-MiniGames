##
## 抢尾巴：玩家左键命中玩家（进度触发，执行者为攻击者，dealt.min=1.0）
## 只打标记，tick 中再结合受害者标记结算尾巴转移
##
advancement revoke @s only tail_tag/hit_atk
execute unless score tail_tag.state state matches 3..99 run return 0
execute unless entity @s[tag=tail_tag.play,gamemode=adventure] run return 0
tag @s add tail_tag.hit.atk
