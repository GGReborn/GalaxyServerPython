package com.goodgamestudios.galaxy.view.dialogs.battlereport.components
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.portalwarp.GalaxyPortalLoaderComponent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAttackerCountDownComponent extends GalaxyFlashUIComponent
   {
      
      private var warpComponent:GalaxyPortalLoaderComponent;
      
      public function GalaxyAttackerCountDownComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.countDownComponent.btn_secondwave.icon_Holder.replaceIcon(Icon_Attack);
         this.countDownComponent.btn_secondwave.toolTipText = Constants_XML_Ids.COMBATLOG_TT_ATTACK_RESUME;
         this.warpComponent = new GalaxyPortalLoaderComponent(this.countDownComponent);
         this.warpComponent.enabled = false;
         this.warpComponent.radiusSize = GalaxyPortalLoaderComponent.SMALL_RADIUS_STYLE;
         textfieldManager.saveAndSetText(this.countDownComponent.txt_info,Constants_XML_Ids.COMBATLOG_TT_ATTACK_RESUME);
      }
      
      override public function show() : void
      {
         super.show();
         this.countDownComponent.btn_secondwave.enableButton = true;
         this.warpComponent.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleRefightTimeSignal.add(this.onChangeBattleRefightTime);
      }
      
      override public function hide() : void
      {
         this.warpComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.battleRefightTimeSignal.remove(this.onChangeBattleRefightTime);
         super.removeEventsOnHide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target == this.countDownComponent.btn_secondwave && (param1.target as BasicButton).enabled)
         {
            this.continueFight();
         }
      }
      
      private function continueFight() : void
      {
         this.countDownComponent.btn_secondwave.enableButton = false;
         GalaxyModel.battleData.attackEnemy();
      }
      
      private function onChangeBattleRefightTime(param1:String) : void
      {
         textfieldManager.setText(this.countDownComponent.txt_countdown,param1);
      }
      
      private function get countDownComponent() : SecondAttackCountdown
      {
         return disp as SecondAttackCountdown;
      }
   }
}

