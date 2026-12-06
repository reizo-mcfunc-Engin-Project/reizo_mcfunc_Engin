#> reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/_
#
# 
#
# @within function reizo_mcfunc_engin:asset/item/.manager/set_data/init/_

# 再帰で追加
function reizo_mcfunc_engin:asset/item/.manager/set_data/init/slot/foreach

# 実行できるスロットの量を保存
execute store result entity @s Item.components."minecraft:custom_data".Item.Registry.SlotLen int 1 run data get storage reizo_mcfunc_engin:item Registry.Slot.data

# NotHoldが有効ならInventoryもターゲットにされる。
execute \
if data storage reizo_mcfunc_engin:item Register{NotHold:1b} run \
data modify storage reizo_mcfunc_engin:item Registry.TargetType set value "Inventory"