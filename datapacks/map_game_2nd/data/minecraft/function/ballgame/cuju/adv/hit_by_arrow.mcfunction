# 蹴鞠：被持球者攻击/射中（通用伤害类型），把球传给受伤玩家
advancement revoke @s only cuju/arrow_hit_player
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1 run return 0
execute unless entity @s[team=ballgame,gamemode=adventure] run return 0
# 受击者本身已是持球者时不算传球（例如被抢断攻击）
execute if entity @s[tag=cuju.holder] run return 0
# 合法：场上存在持球者（射箭飞行期间射手保留持有标记）
# 持球者已离场/掉线时：清除命中的无主箭矢与轨迹，交由 tick 兜底生成自由球
execute unless entity @a[team=ballgame,tag=cuju.holder] at @s as @e[type=arrow,distance=..3,sort=nearest,limit=1] run tag @s add cuju.arrow
execute unless entity @a[team=ballgame,tag=cuju.holder] at @s run kill @e[type=arrow,tag=cuju.arrow,distance=..5]
execute unless entity @a[team=ballgame,tag=cuju.holder] run kill @e[type=marker,tag=cuju.arrow.trail]
execute unless entity @a[team=ballgame,tag=cuju.holder] run return 0
# 移除命中的箭矢（若有）
execute at @s as @e[type=arrow,distance=..3,sort=nearest,limit=1] run tag @s add cuju.arrow
execute at @s run kill @e[type=arrow,tag=cuju.arrow,distance=..5]
kill @e[type=marker,tag=cuju.arrow.trail]
# 清除原持球者状态并给受伤玩家球权
function minecraft:ballgame/cuju/player/give_ball
tellraw @a[team=ballgame] ["§e传球给 ",{"selector":"@s"},"！"]
title @s actionbar ["§a你接到了传球！"]
execute at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1