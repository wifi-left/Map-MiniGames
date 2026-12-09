##
## 躲猫猫：每秒逻辑入口（由 seconds/2 在 hide.state >= 1 时调用）
##
# 高等级抗性：防止除虚空以外的大部分伤害（倒地/命中用虚空伤害单独扣血）
effect give @a[team=hide.play.ani,gamemode=adventure] minecraft:resistance 2 25 true
effect give @a[team=hide.play.hun,gamemode=adventure] minecraft:resistance 2 25 true
# 躲藏者隐身：只能看到伪装方块，看不到玩家模型（倒地者/飞行中除外）
execute as @a[team=hide.play.ani,gamemode=adventure] unless score @s hide.down matches 1.. unless entity @s[tag=hide.flying] run effect give @s minecraft:invisibility 2 0 true
effect give @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0}] minecraft:water_breathing 2 0 true
# 冷却改用物品自身的 use_cooldown，保持经验等级为 0，避免 carrot_stick 的 level=..0 判定挡住技能
xp set @a[team=hide.play.ani,gamemode=adventure] 0 levels
xp set @a[team=hide.play.hun,gamemode=adventure] 0 levels

# 伪装 / 诱饵 / 飞行 / 枪械（嘲讽复用枪械冷却）的计分板冷却倒计时（每秒 -1）
execute as @a[team=hide.play.ani,scores={hide.cd.disguise=1..}] run scoreboard players remove @s hide.cd.disguise 1
execute as @a[team=hide.play.ani,scores={hide.cd.decoy=1..}] run scoreboard players remove @s hide.cd.decoy 1
execute as @a[team=hide.play.ani,scores={hide.cd.fly=1..}] run scoreboard players remove @s hide.cd.fly 1
execute as @a[team=hide.play.hun,scores={hide.cd.fly=1..}] run scoreboard players remove @s hide.cd.fly 1
execute as @a[team=hide.play.hun,scores={hide.cd.gun=1..}] run scoreboard players remove @s hide.cd.gun 1
execute as @a[team=hide.play.ani,scores={hide.cd.gun=1..}] run scoreboard players remove @s hide.cd.gun 1

execute as @a[team=hide.play.ani,gamemode=adventure] run function hideseek/during/aniitem
execute as @a[team=hide.play.hun,gamemode=adventure] run function hideseek/during/hunitem
function hideseek/during/testanimal

# 实时人数统计
scoreboard players set hide.animalscount board 0
scoreboard players set hide.restanimals board 0
scoreboard players set hide.downcnt board 0
scoreboard players set hide.huntscount board 0
execute as @a[team=hide.play.ani,gamemode=adventure] run scoreboard players add hide.animalscount board 1
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0}] run scoreboard players add hide.restanimals board 1
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=1..}] run scoreboard players add hide.downcnt board 1
execute as @a[team=hide.play.hun,gamemode=adventure] run scoreboard players add hide.huntscount board 1

# 没有猎人在线 → 立即结束（躲藏者获胜）
execute if score hide.state state matches 2 if score hide.huntscount board matches ..0 run function hideseek/gameover/nohunt

execute if score hide.state state matches 2 run function hideseek/prepare/step1
execute if score hide.state state matches 1 run function hideseek/second_chase

# bossbar 放在倒计时之后，保证显示值与实际剩余秒数一致
function hideseek/bossbar
