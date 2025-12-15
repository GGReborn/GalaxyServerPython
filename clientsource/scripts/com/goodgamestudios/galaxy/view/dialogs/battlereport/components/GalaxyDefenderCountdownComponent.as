package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyDefenderCountdownComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyDefenderCountdownComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textfieldManager.saveAndSetText(this.countDownComponent.txt_info,Constants_XML_Ids.COMBATLOG_TT_DEFENSE_RESUME);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleRefightTimeSignal.add(this.onChangeBattleRefightTime);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.battleRefightTimeSignal.remove(this.onChangeBattleRefightTime);
         super.removeEventsOnHide();
      }
      
      private function onChangeBattleRefightTime(param1:String) : void
      {
         textfieldManager.setText(this.countDownComponent.txt_countdown,param1);
      }
      
      private function get countDownComponent() : SecondAttackNotification
      {
         return disp as SecondAttackNotification;
      }
   }
}

