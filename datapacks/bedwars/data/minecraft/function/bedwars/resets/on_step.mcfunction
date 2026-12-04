# 起床战争：重置进度显示（由 utils:reset/call_on_step 每批调用）
title @a[tag=bw.player] title ["\u00a7eReseting..."]
$title @a[tag=bw.player] subtitle ["\u00a7bMap: \u00a7f$(display)\u00a77 ; ",{"score":{"name":"utils.reset.done","objective":"state"},"color":"green"},"\u00a7b / \u00a7c",{"score":{"name":"utils.reset.total","objective":"state"},"color":"red"}]
$bossbar set minigames:bedwars name ["\u00a7f\u00a7lBEDWARS 起床战争 \u00a77| \u00a7b",{"text":"$(display)","color":"aqua"}," \u00a77",{"score":{"name":"utils.reset.done","objective":"state"},"color":"green"},"\u00a77/",{"score":{"name":"utils.reset.total","objective":"state"},"color":"red"}]
execute store result bossbar minigames:bedwars max run scoreboard players get utils.reset.total state
execute store result bossbar minigames:bedwars value run scoreboard players get utils.reset.done state
