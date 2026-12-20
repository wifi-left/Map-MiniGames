##
## 蓝图筑造：清理当前建造台站体内走道（排除建造区与参考区）玩家越界放置的混凝土
## 距站体外墙内缩 1 格，范围 y -52..-46
##
$fill $(ox) -52 $(oz) $(wx) -46 $(oz2) air replace #blueprint:building_blocks
$fill $(e) -52 $(oz) $(ox2) -46 $(oz2) air replace #blueprint:building_blocks
$fill $(rx) -52 $(oz) $(bx2) -46 $(n) air replace #blueprint:building_blocks
$fill $(rx) -52 $(s) $(bx2) -46 $(oz2) air replace #blueprint:building_blocks
$fill $(gx) -52 $(bz) $(gw) -46 $(bz2) air replace #blueprint:building_blocks
