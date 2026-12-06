##
## 密室杀手：结算单行（$(by) = 击杀者 park.uuid，@s = 阵亡杀手）
##
$tellraw @a ["    §c",{"selector":"@s"}," §7被 §e",{"selector":"@a[scores={park.uuid=$(by)}]"}," §7击杀\n"]
