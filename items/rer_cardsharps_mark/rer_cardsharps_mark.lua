function ADVR.onLoad()
    pickup.name = "Cardsharps Mark"
    pickup.desc = "Once used, gambling will give extra rewards for a short period of time"
    pickup.weight = 85
    pickup.maxAmount = 1
    pickup.amountUses = 5
    pickup.price = 30
    pickup.tier = 2
    pickup.spawnsIn = { relicPool.PODEST, relicPool.SHOP, relicPool.SPECIAL, relicPool.BOSS, relicPool.SACRIFICE }
    pickup.isActivateItem = true
    pickup.supportedInMultiplayer = true
    IsActive = false
end

function ADVR.onPickup()
    pickup.RegisterUsable()
end

function ADVR.onPickupActivate()
    IsActive = true
    pickup.CallFunctionIn("Stop", 10)
end

function Stop()
    IsActive = false
end

function ADVR.onSlotMachineGamble()

if game.runSaveManager.isInLoadRoutine == false then
		local amountCoins = math.random(1, 10)
		local amountKeys = math.random(1, 2)
		local randomFood = math.random(0, 2)
	
		for i=0,amountCoins do
			game.SpawnObjectNetwork(objects.ITEM_COIN, game.playerController.rightHand.transform.position)
		end
		for i=0,amountKeys do
			game.SpawnObjectNetwork(objects.ITEM_KEY, game.playerController.rightHand.transform.position)
		end
	
		if randomFood == 0 then
			game.SpawnObjectNetwork(objects.ITEM_FOOD_APPLE, game.playerController.rightHand.transform.position)
		elseif randomFood == 1 then
			game.SpawnObjectNetwork(objects.ITEM_FOOD_YAM, game.playerController.rightHand.transform.position)
		elseif randomFood == 2 then
			game.SpawnObjectNetwork(objects.ITEM_ORB, game.playerController.rightHand.transform.position)
		end

		
	end
end

