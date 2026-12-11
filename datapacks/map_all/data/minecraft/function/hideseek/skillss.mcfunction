##
## 躲猫猫：右键道具分发（由 actions/carrot_stick_main 在 use.skill 时调用）
## 能力道具仍为胡萝卜钓竿 + 计分板冷却；一次性补给改为 consumable + 进度检测
##
# 使用反馈音效：只播放给使用者本人
playsound minecraft:ui.button.click player @s ~ ~ ~ 0.5 1.2 0
execute if score @s hide.down matches 1.. run return 0
execute unless entity @s[team=hide.play.ani] unless entity @s[team=hide.play.hun] run return 0

execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{ani:1}] run function hideseek/ab/disguise
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{ani:2}] run function hideseek/ab/decoy
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{ani:3}] run function hideseek/ab/taunt
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{fly_arrow:1}] run function hideseek/ab/fly
execute if items entity @s weapon.mainhand carrot_on_a_stick[custom_data~{hide_use:"gun"}] run function hideseek/ab/gun_shoot
