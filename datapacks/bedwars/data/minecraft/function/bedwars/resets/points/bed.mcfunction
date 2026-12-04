# 起床战争：生成一队的床标记 + 两个床方块（宏参数来自 current.beds.<队>）
$summon marker $(fx) $(fy) $(fz) {Tags:["bw.bed.beds","bw.bed.$(team)"]}
$summon marker $(hx) $(hy) $(hz) {Tags:["bw.bed.beds","bw.bed.$(team)"]}
$setblock $(fx) $(fy) $(fz) $(block)[facing=$(facing),occupied=true]
$setblock $(hx) $(hy) $(hz) $(block)[facing=$(facing),part=head,occupied=true]
