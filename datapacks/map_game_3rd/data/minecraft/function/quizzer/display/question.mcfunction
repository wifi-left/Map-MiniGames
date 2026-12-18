##
## 方块问答王：显示当前题目（状态栏 + 题干 + 四个选项合并到同一个 text_display）
##
# 图标存在时文本整体上移 1 格，否则恢复基准
execute if score quizzer.disp.shifted board matches 1 unless data storage quizzer:cur data.icon run function minecraft:quizzer/display/shift_down
execute if score quizzer.disp.shifted board matches 0 if data storage quizzer:cur data.icon run function minecraft:quizzer/display/shift_up

function minecraft:quizzer/display/status

# 图标：有则显示，无则隐藏
execute if data storage quizzer:cur data.icon run execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] item.id set from storage quizzer:cur data.icon
execute if data storage quizzer:cur data.icon run execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] transformation.scale set value [0.8f,0.8f,0.8f]
execute unless data storage quizzer:cur data.icon run execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] item.id set value "minecraft:stone"
execute unless data storage quizzer:cur data.icon run execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.icon,limit=1] transformation.scale set value [0f,0f,0f]
