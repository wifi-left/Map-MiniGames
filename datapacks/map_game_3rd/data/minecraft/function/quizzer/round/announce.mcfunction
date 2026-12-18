##
## 方块问答王：题目播报（title + tellraw + 音效）
##
title @a[team=quizzer] title [{"text":"第 ","color":"gold"},{"score":{"name":"quizzer.qno","objective":"board"},"color":"yellow"},{"text":" 题","color":"gold"}]
title @a[team=quizzer] subtitle [{"text":"限时 ","color":"yellow"},{"score":{"name":"quizzer.cfg.limit_sec","objective":"board"},"color":"gold"},{"text":" 秒 · 右键彩色回答物品作答","color":"yellow"}]

tellraw @a[team=quizzer] [{"text":"\n§6§l════ 第 ","color":"gold"},{"score":{"name":"quizzer.qno","objective":"board"},"color":"yellow"},{"text":"/","color":"gray"},{"score":{"name":"quizzer.total_q","objective":"board"},"color":"yellow"},{"text":" 题 ════\n","color":"gold"},{"nbt":"data.id","storage":"quizzer:cur","color":"gray","interpret":true},{"text":"\n"},{"nbt":"data.q","storage":"quizzer:cur","color":"white","interpret":true},{"text":"\n"},{"text":"§cA. ","color":"red"},{"nbt":"ordered_opts[0]","storage":"quizzer:cur","color":"red","interpret":true},{"text":"\n"},{"text":"§eB. ","color":"yellow"},{"nbt":"ordered_opts[1]","storage":"quizzer:cur","color":"yellow","interpret":true},{"text":"\n"},{"text":"§aC. ","color":"green"},{"nbt":"ordered_opts[2]","storage":"quizzer:cur","color":"green","interpret":true},{"text":"\n"},{"text":"§bD. ","color":"aqua"},{"nbt":"ordered_opts[3]","storage":"quizzer:cur","color":"aqua","interpret":true},{"text":"\n§7右键快捷栏第 §c2§7/§e4§7/§a6§7/§b8 §7格的回答物品提交；提交后本题锁定。\n","color":"gray"}]

playsound minecraft:block.note_block.pling player @a[team=quizzer] -451.5 -59.5 433.5 1 1.2 1
