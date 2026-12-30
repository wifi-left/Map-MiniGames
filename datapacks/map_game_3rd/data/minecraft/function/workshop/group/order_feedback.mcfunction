##
## 工坊大师：给队友播放交付成功音效与标题（分数取镜像后的个人值）
##
playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
title @s title {"text":"队伍交付成功！","color":"green","bold":true}
title @s subtitle [{"text":"队伍积分 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.score"},"color":"gold"},{"text":" ｜ 已完成 ","color":"gray"},{"score":{"name":"@s","objective":"workshop.done"},"color":"yellow"},{"text":" / ","color":"gray"},{"score":{"name":"workshop.order.count","objective":"board"},"color":"yellow"},{"text":" 单","color":"gray"}]
