## 宏：在指定槽位生成仓库宝石实体对
data modify storage gemheist:temp current set value {}
$data modify storage gemheist:temp current set from storage gemheist:config slots[$(code)]
function minecraft:gemheist/vault/summon_with_current with storage gemheist:temp current
