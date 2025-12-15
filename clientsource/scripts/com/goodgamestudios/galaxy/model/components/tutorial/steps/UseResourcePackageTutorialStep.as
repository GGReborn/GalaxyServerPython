package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.controller.serverCommands.globalinventory.GIUCommand;
   import com.goodgamestudios.galaxy.controller.serverCommands.shop.BIICommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.globalinventory.GalaxyGlobalInventoryPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.tutorial.GalaxyTutorialGuidePanel;
   import flash.display.MovieClip;
   
   public class UseResourcePackageTutorialStep extends AbstractTutorialStep
   {
      
      public static const BUILDING_WOD_ID:int = 72000;
      
      public static const CLOSE_START:String = "CLOSE_START";
      
      public static const OPEN_SPACESHOP:String = "OPEN_SPACESHOP";
      
      public static const BUY_ITEM:String = "BUY_ITEM";
      
      public static const OPEN_INVENTORY:String = "OPEN_INVENTORY";
      
      public static const USE_ITEM:String = "USE_ITEM";
      
      public function UseResourcePackageTutorialStep()
      {
         super();
      }
      
      override public function init() : void
      {
         layoutManager.initPanel(GalaxyPremiumShopPanel.NAME);
         layoutManager.initPanel(GalaxyGlobalInventoryPanel.NAME);
         super.init();
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(OPEN_SPACESHOP,this.premiumShop.show,this.onOpenShop,true);
         setSubStep(BUY_ITEM,BIICommand.onTutorialUseItem,this.handleBuySelectedItem,true);
         setSubStep(OPEN_INVENTORY,this.globalInventory.show,this.onOpenInventory,false);
         setSubStep(USE_ITEM,GIUCommand.onTutorialUseItem,this.saveStep,true);
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      override protected function onStart() : void
      {
         super.onStart();
         initButtons();
         this.initButtonsOnCloseStart();
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_shop);
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_shop);
      }
      
      override public function initButtonsOnCloseStart() : void
      {
         super.initButtonsOnCloseStart();
         actionPanel.panel.btn_shop.enableButton = true;
         actionPanel.panel.btn_shop.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_PREMIUMSHOP;
      }
      
      private function onOpenShop() : void
      {
         if(GalaxyModel.globalInventory.getInventoryAmountByWodId(this.toCreateElementWodId) > 0)
         {
            this.handleBuySelectedItem();
            return;
         }
         actionPanel.panel.btn_shop.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         actionPanel.panel.btn_shop.enableButton = false;
         this.premiumShop.panel.btn_close.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         this.premiumShop.panel.btn_close.enableButton = false;
         layoutManager.showPanel(GalaxyTutorialGuidePanel.NAME);
         if(this.premiumShop.currentCategory == Constants_Basic.PREMIUM_RESOURCES)
         {
            if(this.premiumShop.selectedVO.wodId == this.toCreateElementWodId)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.premiumShop.panel.comp_itemPreview.btn_buy,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse);
               layoutManager.tutorialLayoutElementsManager.spotOnElement(this.premiumShop.panel.comp_itemPreview.btn_buy);
            }
            else
            {
               revertLastDoneSubStep();
            }
         }
         else
         {
            revertLastDoneSubStep();
         }
      }
      
      private function handleBuySelectedItem() : void
      {
         this.premiumShop.panel.comp_itemPreview.btn_buy.enableButton = false;
         actionPanel.panel.btn_inventory.enableButton = true;
         actionPanel.panel.btn_inventory.toolTipText = Constants_XML_Ids.BOTTOMHUD_TT_INVENTORY;
         layoutManager.tutorialLayoutElementsManager.spotOnElement(actionPanel.panel.btn_inventory);
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(actionPanel.panel.btn_inventory);
      }
      
      private function onOpenInventory() : void
      {
         actionPanel.panel.btn_inventory.toolTipText = Constants_XML_Ids.TUTORIAL_TT_FOLLOW_INSTRUCTIONS;
         actionPanel.panel.btn_inventory.enableButton = false;
      }
      
      override public function saveStep() : void
      {
         this.premiumShop.hide();
         this.premiumShop.panel.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.premiumShop.panel.btn_close.enableButton = true;
         layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
         layoutManager.tutorialLayoutElementsManager.removeHighlight();
         super.saveStep();
      }
      
      override public function get toCreateElementWodId() : int
      {
         return BUILDING_WOD_ID;
      }
      
      private function get globalInventory() : GalaxyGlobalInventoryPanel
      {
         return layoutManager.getPanel(GalaxyGlobalInventoryPanel.NAME) as GalaxyGlobalInventoryPanel;
      }
      
      private function get premiumShop() : GalaxyPremiumShopPanel
      {
         return layoutManager.getPanel(GalaxyPremiumShopPanel.NAME) as GalaxyPremiumShopPanel;
      }
   }
}

