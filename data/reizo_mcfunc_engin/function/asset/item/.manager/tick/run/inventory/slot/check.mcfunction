#> reizo_mcfunc_engin:asset/item/.manager/tick/run/inventory/slot/check
#
# 
#
# @within function reizo_mcfunc_engin:asset/item/.manager/tick/run/inventory/_

# スコアにも入れておく
execute store result score $Item.Slot reizo_mcfunc_Engin.Temp run data get storage reizo_mcfunc_engin:item Inventory.Top.Slot

# 動作出来るスロットを退避
data modify storage reizo_mcfunc_engin:item Check.RunSlots set from storage reizo_mcfunc_engin:item Inventory.Top.components."minecraft:custom_data".Item.Registry.Slot

# 対象の値以外を変更し、その変更数を入手する
execute store result storage reizo_mcfunc_engin:item Check.ChangeCount int 1 run data modify storage reizo_mcfunc_engin:item Check.RunSlots[].Value set from storage reizo_mcfunc_engin:item Inventory.Top.Slot

# 変更数が配列の数と一致しなければ現在確認してるスロットと同じスロットが登録されているということなので動く
execute store result storage reizo_mcfunc_engin:item Check.IsMatch byte 1 run data modify storage reizo_mcfunc_engin:item Check.ChangeCount set from storage reizo_mcfunc_engin:item Inventory.Top.components."minecraft:custom_data".Item.Registry.SlotLen

# チェック
    # NotHold
    execute \
    if data storage reizo_mcfunc_engin:item Inventory.Top.components."minecraft:custom_data".Item.Registry{NotHold:1b} \
    unless data storage reizo_mcfunc_engin:item Check{IsMatch:1b} run \
    return run function reizo_mcfunc_engin:asset/item/.manager/tick/run/inventory/slot/run/not_hold
    # インベントリ
    execute \
    unless data storage reizo_mcfunc_engin:item Inventory.Top.components."minecraft:custom_data".Item.Registry{IsTicking:0b} \
    if data storage reizo_mcfunc_engin:item Check{IsMatch:1b} run \
    function reizo_mcfunc_engin:asset/item/.manager/tick/run/inventory/slot/run/_