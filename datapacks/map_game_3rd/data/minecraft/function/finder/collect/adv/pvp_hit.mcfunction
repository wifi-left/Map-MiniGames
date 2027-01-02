##
## 采蜜大作战：玩家近战命中（进度触发，执行者为攻击者，dealt.min=1.0）
## 只打标记，固定 2 点模拟扣血在 tick 中结算
##
advancement revoke @s only finder/collect/pvp_hit
execute unless score finder.state state matches 3..99 run return 0
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,gamemode=adventure] run return 0
tag @s add finder.hit.atk
