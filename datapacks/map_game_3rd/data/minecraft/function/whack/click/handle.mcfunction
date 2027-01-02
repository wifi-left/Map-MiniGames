##
## 打地鼠：处理目标 interaction 实体左键攻击（执行者 = interaction 实体 @s）
## 读取攻击者 UUID 与目标数据，匹配在局玩家后结算计分并令目标消失
##
execute unless data entity @s attack.player run return 0
execute store result score UUID.target.0 temp run data get entity @s attack.player[0]
execute store result score UUID.target.1 temp run data get entity @s attack.player[1]
execute store result score UUID.target.2 temp run data get entity @s attack.player[2]
execute store result score UUID.target.3 temp run data get entity @s attack.player[3]
data remove entity @s attack
tag @a[team=whack] remove whack.clicker
execute as @a[team=whack] run function minecraft:whack/click/match

# 读取目标洞口编号（1..16）与类型（1普通/2金色/3炸弹）
execute store result score whack.tmp.slot board run data get entity @s data.whack.slot
execute store result score whack.tmp.type board run data get entity @s data.whack.type

# 仅对局进行中且攻击者为在局冒险玩家才有效
execute unless score whack.state state matches 3 run return 0
execute unless entity @a[team=whack,tag=whack.clicker,scores={whack.cd=0..},gamemode=adventure] run return 0

# 炸弹冷却中：本次攻击无效（目标保留）
execute if entity @a[team=whack,tag=whack.clicker,scores={whack.cd=1..}] run return 0

# 结算命中：计分并立即移除该洞口目标
execute as @a[team=whack,tag=whack.clicker] run function minecraft:whack/click/score
function minecraft:whack/slot/despawn
