##
## 躲猫猫：被刀/枪命中 → 倒地（以受害者 @s 执行）
##
execute if score @s hide.down matches 1.. run return 0
execute unless entity @s[team=hide.play.ani,gamemode=adventure] run return 0

# 记录给“最近猎人”的记分上下文（首次击倒 +3；击倒嘲讽目标额外 +2）
scoreboard players operation hide.victim.once board = @s hide.once
scoreboard players set hide.tauntbonus board 0
execute if score @s hide.tauntwin matches 1.. run scoreboard players set hide.tauntbonus board 1
execute at @s as @a[team=hide.play.hun,gamemode=adventure,distance=..32,sort=nearest,limit=1] run function hideseek/down/attacker_award

# 倒地时长：猎/躲比例越高，转化越慢（15 / 20 / 25 / 30 秒）
scoreboard players set @s hide.down 15
execute if score hide.huntscount board = hide.animalscount board run scoreboard players set @s hide.down 20
execute if score hide.huntscount board > hide.animalscount board run scoreboard players set @s hide.down 25
scoreboard players operation hide.temp board = hide.animalscount board
scoreboard players set 2 temp 2
scoreboard players operation hide.temp board *= 2 temp
execute if score hide.huntscount board >= hide.temp board run scoreboard players set @s hide.down 30

# 小局保护：只剩 1 个动物时，第一次倒地改为 10 秒后自救
execute if score hide.animalscount board matches 1 unless entity @s[tag=hide.selfrevive] run scoreboard players set @s hide.down 10
execute if score hide.animalscount board matches 1 unless entity @s[tag=hide.selfrevive] run tag @s add hide.selfrevive

# 清除嘲讽 / 气息 / 救援进度
scoreboard players set @s hide.taunt 0
scoreboard players set @s hide.tauntwin 0
scoreboard players set @s hide.breath 0
scoreboard players set @s hide.rescue 0
scoreboard players set @s hide.once 1

function hideseek/lib/kill_disguise
ride @s dismount
effect clear @s
effect give @s minecraft:resistance infinite 25 true
effect give @s minecraft:glowing infinite 0 true
# 模拟死亡：先回满血，再进入倒地（濒死）状态；位置固定，队友可以救援
effect give @s minecraft:instant_health 1 6 true
# 禁足装备：移速归零、击退抗性拉满、跳跃归零；被救起后移除
item replace entity @s armor.head with carved_pumpkin[unbreakable={},enchantments={"minecraft:binding_curse":1},custom_data={hide_down:1},item_name='\u00a7c倒地',attribute_modifiers=[{type:"movement_speed",slot:"head",id:"hide_down_speed",amount:-2.0,operation:"add_multiplied_base"},{type:"knockback_resistance",slot:"head",id:"hide_down_kb",amount:1.0,operation:"add_value"},{type:"jump_strength",slot:"head",id:"hide_down_jump",amount:-2.0,operation:"add_multiplied_base"}]]
title @s title {"text":"你倒下了！","color":"red","bold":true}
title @s subtitle {"text":"队友静止靠近 1.5 格内 3 秒可把你救起","color":"yellow"}
tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"selector":"@s"},{"text":" 倒下了！",color:"red"}]
tellraw @a[team=hide.play.hun] [{"text":"[躲猫猫] ",color:"gold"},{"text":"你击倒了一名躲避者！",color:"red"}]
playsound minecraft:entity.player.hurt player @a ~ ~ ~ 1 0.8 1
