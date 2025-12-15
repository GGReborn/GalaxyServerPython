package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   
   public class GalaxyBattleDefenderRewardPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBattleDefenderRewardPanel";
      
      public function GalaxyBattleDefenderRewardPanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.rewardPanel.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
      }
      
      override public function show() : void
      {
         super.show();
         this.initTextFields();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleHonorChanged.add(this.onBattleChangedSignal);
      }
      
      override protected function initTextFields() : void
      {
         super.initTextFields();
         this.resetValues();
         textFieldManager.saveAndSetText(this.rewardPanel.txt_title,Constants_XML_Ids.ATTACK_COPY_LOOT_RESOURCE);
      }
      
      private function resetValues() : void
      {
         textFieldManager.setText(this.rewardPanel.txt_amountHonor,"0");
      }
      
      private function onBattleChangedSignal(param1:Number) : void
      {
         textFieldManager.setText(this.rewardPanel.txt_amountHonor,param1.toString());
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.battleHonorChanged.remove(this.onBattleChangedSignal);
         super.removeEventsOnHide();
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.x = disp.stage.stageWidth;
         }
      }
      
      private function get rewardPanel() : BattleHonorRewardPanel
      {
         return disp as BattleHonorRewardPanel;
      }
   }
}

