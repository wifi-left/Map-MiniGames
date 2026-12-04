# 起床战争：只重新放置一队的两个床方块（用于床被自己人挖掉后的复原）
$setblock $(fx) $(fy) $(fz) $(block)[facing=$(facing),occupied=true]
$setblock $(hx) $(hy) $(hz) $(block)[facing=$(facing),part=head,occupied=true]
