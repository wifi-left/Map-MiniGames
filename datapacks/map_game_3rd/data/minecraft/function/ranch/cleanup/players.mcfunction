##
## 兽圈争霸：清理全部玩家的本游戏标签、计分项、武器与进度
##
clear @a *[custom_data~{ranch_weapon:1}]
clear @a *[custom_data~{ranch_peace:1}]
clear @a *[custom_data~{ranch_stealth:1}]
tag @a remove ranch.play
tag @a remove ranch.dead
tag @a remove ranch.protect
scoreboard players reset @a ranch.t
advancement revoke @a only ranch/player_hurt_by_mob_light
advancement revoke @a only ranch/player_hurt_by_mob_heavy
