# 命中效果档：麻醉（减速/致盲/黑暗 + 提示）
effect give @s slowness 5 25 true
effect give @s blindness 5 0 true
effect give @s darkness 5 25 true
tellraw @s ["\u00a7c你被麻醉枪麻醉了。"]
return 1
