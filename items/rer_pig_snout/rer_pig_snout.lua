function ADVR.onLoad()
    pickup.name = "Pig Snout"
    pickup.desc = "Food has a chance to heal less than usual but gain a large discount boost"
    pickup.weight = 80
    pickup.maxAmount = 1
    pickup.tier = 3
    pickup.amountUses = -1
    pickup.price = 20
    pickup.spawnsIn = { relicPool.SECRET, relicPool.SHOP, relicPool.CHEST, relicPool.GOLDEN_CHEST,
        relicPool.PODEST }
    pickup.supportedInMultiplayer = true
end

function ADVR.onPickup()
    pickup.RegisterItem()
	player.ShopDiscount.RegisterAddend(pickup.id, 0.3, true)
end

function ADVR.onFoodEaten()
	if helperMethods.IsValidWithLuck(0.0, 0.8, 0.5) then
		player.Heal(-1)
	end
end