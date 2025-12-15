package com.goodgamestudios.galaxy.view.ingameuicomponents.iso.states
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.globalinventory.C2SGlobalInventoryStoreBuilding;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.events.MouseEvent;
   
   public class DecorationRingMenuState extends ARingMenuState implements IRingMenuState
   {
      
      public function DecorationRingMenuState()
      {
         super();
      }
      
      override public function initComponent() : void
      {
         super.initComponent();
         this.setStoreBtn();
      }
      
      private function setStoreBtn() : void
      {
         ringMenu.btn_special.visible = targetBuilding.build.isBuilded;
         ringMenu.btn_special.iconHolder.replaceIcon(Icon_StoreSimple);
         ringMenu.btn_special.textId = Constants_XML_Ids.RINGMENU_TT_STORE_DECORATION;
         ringMenu.btn_special.toolTipText = null;
         if(GalaxyModel.tutorialData.active)
         {
            ringMenu.btn_special.enableButton = false;
            ringMenu.btn_special.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         }
         else
         {
            ringMenu.btn_special.enableButton = true;
         }
      }
      
      override protected function checkSpecialBuildingSettingForUpradeButton() : void
      {
         if(!GalaxyModel.researchData.isItemResearched(Constants_Basic.BUILDING_CATEGORY_DEFENSE,targetBuildingUpdateVO.wodId))
         {
            ringMenu.btn_upgradeBuilding.enableButton = false;
            ringMenu.btn_upgradeBuilding.toolTipText = Constants_XML_Ids.TERMS_TT_REQUIRED_RESEARCH_UPGRADE;
         }
      }
      
      private function onStoreBuilding() : void
      {
         var _loc1_:Object = {"OID":ringMenuDelegator.currentBuildingObjectID};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SGlobalInventoryStoreBuilding(_loc1_));
         ringMenuDelegator.hide();
      }
      
      override protected function onClickRingMenu(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClickRingMenu(param1);
         switch(param1.target)
         {
            case ringMenu.btn_special:
               this.onStoreBuilding();
         }
      }
   }
}

