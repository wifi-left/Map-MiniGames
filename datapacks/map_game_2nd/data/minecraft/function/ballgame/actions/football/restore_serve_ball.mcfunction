# 恢复开球点位置与朝向并清空速度（执行者为球）
$tp @s $(x) $(y) $(z) $(yaw) $(pitch)
data modify entity @s Motion[0] set value 0d
data modify entity @s Motion[1] set value 0d
data modify entity @s Motion[2] set value 0d
