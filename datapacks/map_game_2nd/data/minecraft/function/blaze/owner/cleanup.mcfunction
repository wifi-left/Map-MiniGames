# 清理全部玩家追踪 marker（整场结束/重置时调用，避免跨局残留）
# 执行者不限
execute in killerworld run kill @e[type=marker,tag=blaze.owner.track]
