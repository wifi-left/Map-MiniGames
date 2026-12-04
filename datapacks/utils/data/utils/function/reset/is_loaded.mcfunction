# 公共重置 API：检查某个维度中的一个位置所在区块是否已加载
# 用法：function utils:reset/is_loaded with storage utils:reset chk
$execute in $(dim) if loaded $(x) $(y) $(z) run return 1
return 0
