# 本轮结束判定目标球：停在金块上则保持不动，否则吸附到最近固定金块
execute if block ~ ~-1 ~ gold_block run return run function minecraft:ballgame/bowls/target/stay
function minecraft:ballgame/bowls/target/snap
