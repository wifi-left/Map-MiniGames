##
## 密室杀手：手枪冷却结束（清空经验条）
## 以冷却结束的玩家为 @s 执行
##
xp set @s 0 points
xp set @s 0 levels
# 快捷栏内仍有手枪时播放结束提示音
execute if items entity @s hotbar.* carrot_on_a_stick[custom_data~{killer_item:"gun"}] run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1 1
