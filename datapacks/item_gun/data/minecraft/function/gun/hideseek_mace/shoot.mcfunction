##
## 躲猫猫：发射魔法箭（参考密室杀手手枪，同一 tick 内完成弹道、瞬间命中）
## 保持原本伤害（由 gun/hideseek_mace/hit 结算，7 点）
## 魔法箭无视墙体（原 gun.ignorewalls 行为，这里不做任何墙体检测）
##
# 清掉可能残留的弹道标记
kill @e[tag=hideseek.ray]

# 弹道标记：承载开枪者 UUID 与剩余步数，同时作为弹道当前点
summon marker ~ ~ ~ {Tags:["hideseek.ray","hideseek.ray.new"],data:{guntype:hideseek_mace}}
tp @e[tag=hideseek.ray.new] @s
tp @e[tag=hideseek.ray.new] ~ ~1.6 ~
scoreboard players operation @e[tag=hideseek.ray.new,limit=1] park.uuid = @s park.uuid
scoreboard players set @e[tag=hideseek.ray.new] PSTJ 16
tag @e[tag=hideseek.ray.new] remove hideseek.ray.new

playsound minecraft:block.piston.contract player @s ~ ~ ~ 1 2 1
item modify entity @s weapon.mainhand usegun

# 从眼睛高度沿视线每 0.5 格一步，一 tick 内走完 8 格
execute as @e[tag=hideseek.ray] at @s run function gun/hideseek_mace/step
