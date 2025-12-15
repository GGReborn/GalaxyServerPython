package com.goodgamestudios.galaxy.controller.serverCommands.station
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.UseInstantEnum;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.commandVO.constructionlist.C2SUnlockConstructionSlotVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SBuyObjectVO;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.GalaxyBuildingRepairAllDialog;
   import com.goodgamestudios.galaxy.view.dialogs.building.properties.GalaxyBuildingRepairAllDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.notenough.GalaxyNotEnoughResourcesDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyUseAdditionalPremiumDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.standard.GalaxyStandardOkDialog;
   import com.goodgamestudios.galaxy.view.dialogs.standard.properties.GalaxyStandardOkDialogProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   
   public class EBUCommand extends GalaxyCommand
   {
      
      public static var tempBuildVO:GalaxyWorldObjectVO;
      
      public function EBUCommand()
      {
         super();
      }
      
      public static function checkTutorial(param1:int) : void
      {
         GalaxyModel.tutorialData.waitForServerValidation = false;
         if(param1 == ErrorCodes.ALL_OK)
         {
            GalaxyModel.tutorialData.currentStep.processUserInteraction(checkTutorial);
         }
         else
         {
            GalaxyModel.tutorialData.currentStep.revertLastDoneSubStep();
         }
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_BUY_OBJECT;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         var _loc4_:ShopComponent = null;
         var _loc5_:GalaxyBuildingRepairAllDialogProperties = null;
         var _loc6_:int = 0;
         var _loc7_:GalaxyUseAdditionalPremiumDialogProperties = null;
         if(GalaxyModel.tutorialData.active)
         {
            checkTutorial(param1);
         }
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.stationData.addNewObject(_loc3_);
               GalaxyModel.buildConstructionList.parse_SCL(_loc3_.scl);
               EBUCommand.tempBuildVO = null;
               break;
            case ErrorCodes.NO_FREE_CONSTRUCTION_SLOT:
               if(GalaxyModel.buildConstructionList.allSlotsBought())
               {
                  layoutManager.showDialog(GalaxyStandardOkDialog.NAME,new GalaxyStandardOkDialogProperties(GenericTextIds.ALERT_INFORMATION,Constants_XML_Ids.ALERT_COPY_BUILDSLOTS_OCCUPIED,null,"",[SharedConstants.MAX_BUILDING_SLOTS]));
                  this.removeDragItem();
                  return false;
               }
               if(!EBUCommand.tempBuildVO)
               {
                  this.removeDragItem();
                  return false;
               }
               _loc4_ = EBUCommand.tempBuildVO.getComponent(ShopComponent.TYPE) as ShopComponent;
               if(GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(_loc4_))
               {
                  _loc6_ = SharedBalancing.CONSTRUCTION_SLOT_RENT_TIME * Constants_Time.SEC2DAYS;
                  layoutManager.showDialog(GalaxyBuySlotDialog.NAME,new GalaxyBuySlotDialogProperties(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM),this.onBuyItemAndUnlockSlotWithResources,Constants_XML_Ids.REQUEST_TITLE_BUILDSLOT,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT_ALERT,_loc6_.toString()));
                  break;
               }
               _loc7_ = new GalaxyUseAdditionalPremiumDialogProperties();
               _loc7_.shopComponent = _loc4_;
               _loc7_.instant = UseInstantEnum.DontUse;
               _loc7_.useAdditionalPremium = UseAdditionalPremiumEnum.Use;
               _loc7_.functionConfirm = this.onBuyItemAndUnlockSlotWithPremium;
               layoutManager.showDialog(GalaxyNotEnoughResourcesDialog.NAME,_loc7_);
               break;
            case ErrorCodes.INVALID_POSITION:
               break;
            case ErrorCodes.DAMAGED_BUILDING_HQ_OR_POPULATION:
               _loc5_ = new GalaxyBuildingRepairAllDialogProperties();
               _loc5_.premiumCosts = SharedBalancing.BUILDING_REPAIR_ALL_PREMIUM;
               _loc5_.isUpgradeRequest = true;
               layoutManager.showDialog(GalaxyBuildingRepairAllDialog.NAME,_loc5_);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         this.removeDragItem();
         return false;
      }
      
      private function onBuyItemAndUnlockSlotWithResources(param1:Array = null) : void
      {
         if(GalaxyModel.buildConstructionList.playerCanBuyNextSlot())
         {
            this.unlockSlot();
            this.buyItem(UseAdditionalPremiumEnum.DontUse);
         }
         else
         {
            showErrorDialog(ErrorCodes.NOT_ENOUGH_CURRENCY_PREMIUM,param1);
         }
      }
      
      private function onBuyItemAndUnlockSlotWithPremium(param1:UseAdditionalPremiumEnum, param2:UseInstantEnum) : void
      {
         if(GalaxyModel.buildConstructionList.playerCanBuyNextSlot())
         {
            this.unlockSlot();
            this.buyItem(param1);
         }
         else
         {
            showErrorDialog(ErrorCodes.NOT_ENOUGH_CURRENCY_PREMIUM,null);
         }
      }
      
      private function unlockSlot() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SUnlockConstructionSlotVO());
      }
      
      private function buyItem(param1:UseAdditionalPremiumEnum) : void
      {
         var _loc2_:Object = {
            "WID":EBUCommand.tempBuildVO.wodId,
            "X":EBUCommand.tempBuildVO.x,
            "Y":EBUCommand.tempBuildVO.y,
            "R":EBUCommand.tempBuildVO.isoRotation,
            "UAP":param1.bool
         };
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyObjectVO(_loc2_));
      }
      
      private function removeDragItem() : void
      {
         layoutManager.isoScreen.isoWorld.mouse.unLockDragObject();
         layoutManager.isoScreen.isoWorld.mouse.removeIDragObject();
      }
   }
}

