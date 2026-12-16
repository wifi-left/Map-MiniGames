## 宏：按槽位编号把配置载入 gemheist:temp current
data modify storage gemheist:temp current set value {}
$data modify storage gemheist:temp current set from storage gemheist:config slots[$(idx)]
