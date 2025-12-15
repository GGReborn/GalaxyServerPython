package com.goodgamestudios.galaxy.view.panels
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyPremiumPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyPremiumPanel";
      
      public function GalaxyPremiumPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_PREMIUM;
      }
      
      override public function show() : void
      {
         super.show();
         this.onTutorialFinished();
         if(this.panel.icon_premium)
         {
            this.panel.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         }
         this.onCurrencyChange();
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.userData.premiumChangeSignal.add(this.onCurrencyChange);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.add(this.onTutorialFinished);
         }
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.premiumChangeSignal.remove(this.onCurrencyChange);
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.onTutorialFinished);
         super.removeEventsOnHide();
      }
      
      private function onTutorialFinished() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            this.panel.btn_addPremium.toolTipText = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS;
            this.panel.btn_addPremium.enableButton = false;
         }
         else
         {
            this.panel.btn_addPremium.enableButton = true;
            this.panel.btn_addPremium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY_ADD;
         }
      }
      
      private function onCurrencyChange() : void
      {
         textFieldManager.setText(this.panel.txt_amount,GalaxyModel.userData.premium.toString());
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(isLocked || param1.target is BasicButton && !param1.target.enabled)
         {
            return;
         }
         super.onClick(param1);
         if(param1.target == this.panel.btn_addPremium)
         {
            controller.addExtraGold();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      protected function get panel() : PremiumPanel
      {
         return disp as PremiumPanel;
      }
   }
}

