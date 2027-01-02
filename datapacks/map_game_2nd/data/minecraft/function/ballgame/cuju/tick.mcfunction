# 蹴鞠：每 tick 逻辑（仅比赛中）
execute unless score ballgame.type board matches 3 run return 0
execute unless score ballgame.state state matches 1..99 run return 0
# 全员离队（含小游戏派对跳过时被移入 play.total）：立即按常规结算（队伍已空时不会发放积分）
execute unless entity @a[team=ballgame] run return run function minecraft:ballgame/actions/football/calc_win
execute unless score ballgame.state state matches 1 run return 0
# 确保参赛者穿着队伍衣服（队伍 ballgame 中冒险模式玩家即本场参赛者）
execute as @a[team=ballgame,gamemode=adventure] unless items entity @s armor.chest leather_chestplate run function minecraft:ballgame/actions/football/give_team_clothes
# 球在场上时同步交互实体位置
execute as @e[type=interaction,tag=cuju.ball.interact] at @s run tp @s @e[type=armor_stand,tag=cuju.ball,limit=1,sort=nearest]
# 新射出的箭矢：标记并让持弓者失去持弓
execute as @e[type=arrow,x=960,y=-70,z=-235,dx=50,dy=100,dz=130,tag=!cuju.arrow] at @s run function minecraft:ballgame/cuju/arrow/claim_new
# 持球者离场/掉线：无在线持球者时回收无主箭矢/轨迹与抢断临时状态（仅看仍在球类游戏队伍中的玩家）
function minecraft:ballgame/cuju/leave
# 清理掉落的蹴鞠弓/箭
execute in overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{cuju_bow:1}}}}]
execute in overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{cuju_arrow:1}}}}]
# 持弓者若丢失弓/箭（如主动丢弃），直接补发物品，球权不变
execute as @a[team=ballgame,tag=cuju.holder,tag=!cuju.shooter] unless items entity @s container.* bow[custom_data~{cuju_bow:1}] run function minecraft:ballgame/cuju/bow/give
execute as @a[team=ballgame,tag=cuju.holder,tag=!cuju.shooter] unless items entity @s container.* arrow[custom_data~{cuju_arrow:1}] run function minecraft:ballgame/cuju/bow/give
# 本 tick 玩家攻击事件（抗性 25 下不依赖受击事件，按近战距离判定）
execute as @a[team=ballgame,tag=cuju.holder,tag=!cuju.shooter] at @s if entity @a[team=ballgame,tag=cuju.hit.atk,tag=ball.teamb,distance=..5] if entity @s[team=ballgame,tag=ball.teama] run function minecraft:ballgame/cuju/tackle/tackle
execute as @a[team=ballgame,tag=cuju.holder,tag=!cuju.shooter] at @s if entity @a[team=ballgame,tag=cuju.hit.atk,tag=ball.teama,distance=..5] if entity @s[team=ballgame,tag=ball.teamb] run function minecraft:ballgame/cuju/tackle/tackle
tag @a[team=ballgame] remove cuju.hit.atk
# 箭矢命中球门（含上一 tick 轨迹）
execute as @e[type=arrow,tag=cuju.arrow] at @s run function minecraft:ballgame/cuju/arrow/check_goal
execute as @e[type=arrow,tag=cuju.arrow,tag=cuju.goalhit.red] if score cuju.lastteam board matches 1 run function minecraft:ballgame/cuju/score/a
execute as @e[type=arrow,tag=cuju.arrow,tag=cuju.goalhit.blue] if score cuju.lastteam board matches 2 run function minecraft:ballgame/cuju/score/b
execute as @e[type=arrow,tag=cuju.arrow,tag=cuju.goalhit.red] at @s run function minecraft:ballgame/cuju/arrow/own_goal
execute as @e[type=arrow,tag=cuju.arrow,tag=cuju.goalhit.blue] at @s run function minecraft:ballgame/cuju/arrow/own_goal
# 箭矢命中球门后实体可能已消失：用上一 tick 轨迹标记补判球门
execute if entity @e[type=marker,tag=cuju.arrow.trail] unless entity @e[type=arrow,tag=cuju.arrow] as @e[type=marker,tag=cuju.arrow.trail] at @s if entity @e[type=iron_golem,tag=cuju.goal.red,distance=..4] run tag @s add cuju.goalhit.red
execute if entity @e[type=marker,tag=cuju.arrow.trail] unless entity @e[type=arrow,tag=cuju.arrow] as @e[type=marker,tag=cuju.arrow.trail] at @s if entity @e[type=iron_golem,tag=cuju.goal.blue,distance=..4] run tag @s add cuju.goalhit.blue
execute as @e[type=marker,tag=cuju.arrow.trail,tag=cuju.goalhit.red] if score cuju.lastteam board matches 1 run function minecraft:ballgame/cuju/score/a
execute as @e[type=marker,tag=cuju.arrow.trail,tag=cuju.goalhit.blue] if score cuju.lastteam board matches 2 run function minecraft:ballgame/cuju/score/b
execute as @e[type=marker,tag=cuju.arrow.trail,tag=cuju.goalhit.red] at @s run function minecraft:ballgame/cuju/arrow/own_goal
execute as @e[type=marker,tag=cuju.arrow.trail,tag=cuju.goalhit.blue] at @s run function minecraft:ballgame/cuju/arrow/own_goal
# 若自由球卡进方块/墙内，先移回空气处
function minecraft:ballgame/cuju/ball/fix_stuck
# 高于/等于 y=-53 的自由球给朝中心的小水平 motion，使其自然落回地面
execute as @e[type=armor_stand,tag=cuju.ball] at @s run function minecraft:ballgame/cuju/ball/high_push
# 自由球拾取（触碰即得）
execute as @e[type=armor_stand,tag=cuju.ball] at @s as @a[team=ballgame,gamemode=adventure,distance=..1.0,sort=nearest,limit=1] run function minecraft:ballgame/cuju/ball/pickup
# 兜底：比赛中既无持球者、自由球，也无箭矢/轨迹时重新生成自由球
execute if score ballgame.state state matches 1 if entity @a[team=ballgame,gamemode=adventure] unless entity @a[team=ballgame,tag=cuju.holder] unless entity @e[tag=cuju.ball] unless entity @e[tag=cuju.arrow] unless entity @e[tag=cuju.arrow.trail] run function minecraft:ballgame/cuju/ball/respawn
# 更新箭矢轨迹标记（供下一 tick 判定使用）
kill @e[type=marker,tag=cuju.arrow.trail]
execute as @e[type=arrow,tag=cuju.arrow,limit=1] at @s run summon marker ~ ~ ~ {Tags:["cuju.arrow.trail"]}
