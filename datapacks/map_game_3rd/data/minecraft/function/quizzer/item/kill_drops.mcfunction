##
## 方块问答王：清除掉落的回答物品（不误删等候大厅其他物品）
##
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{quizzer_ans:1}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{quizzer_ans:2}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{quizzer_ans:3}}}}]
execute in minecraft:overworld run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{quizzer_ans:4}}}}]
