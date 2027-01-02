##
## 兽圈争霸：清理单个玩家的本游戏标签、计分项、武器与进度（执行者=玩家）
##
clear @s *[custom_data~{ranch_weapon:1}]
clear @s *[custom_data~{ranch_peace:1}]
clear @s *[custom_data~{ranch_stealth:1}]
tag @s remove ranch.dead
tag @s remove ranch.protect
scoreboard players reset @s ranch.t
advancement revoke @s only ranch/player_hurt_by_mob_light
advancement revoke @s only ranch/player_hurt_by_mob_heavy
