package com.goodgamestudios.galaxy.view.panels.battle
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   import flash.text.TextField;
   
   public class GalaxyBattleAttackerRewardPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBattleAttackerRewardPanel";
      
      public static const PARAM_SILICON:String = "S";
      
      public static const PARAM_TITAN:String = "T";
      
      public static const PARAM_ENERGY:String = "E";
      
      public function GalaxyBattleAttackerRewardPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_BATTLERESOURCEREWARD;
      }
      
      override protected function init() : void
      {
         super.init();
         this.panel.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         this.panel.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         this.panel.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         this.panel.icon_xp.toolTipText = Constants_XML_Ids.VALUES_TT_XP_REWARD;
         this.panel.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
      }
      
      override public function show() : void
      {
         super.show();
         this.initTextFields();
      }
      
      override protected function initTextFields() : void
      {
         super.initTextFields();
         this.resetValues();
         textFieldManager.saveAndSetText(this.panel.txt_title,Constants_XML_Ids.ATTACK_COPY_LOOT_RESOURCE);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.battleData.battleStartSignal.add(this.resetValues);
         GalaxyModel.battleData.battleResourceChangeSignal.add(this.onBattleChangeResources);
         GalaxyModel.battleData.battleHonorChanged.add(this.onBattleChangeHonor);
         GalaxyModel.battleData.battleXpChangeSignal.add(this.onBattleChangeXP);
      }
      
      private function resetValues() : void
      {
         textFieldManager.setText(this.panel.txt_amountEnergy,"0");
         textFieldManager.setText(this.panel.txt_amountTitan,"0");
         textFieldManager.setText(this.panel.txt_amountSilicon,"0");
         textFieldManager.setText(this.panel.txt_amountXP,"0");
         textFieldManager.setText(this.panel.txt_amountHonor,"0");
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.battleData.battleStartSignal.remove(this.resetValues);
         GalaxyModel.battleData.battleResourceChangeSignal.remove(this.onBattleChangeResources);
         GalaxyModel.battleData.battleHonorChanged.remove(this.onBattleChangeHonor);
         GalaxyModel.battleData.battleXpChangeSignal.remove(this.onBattleChangeXP);
      }
      
      private function onBattleChangeXP(param1:Array) : void
      {
         var _loc2_:Number = Number(this.panel.txt_amountXP.text);
         _loc2_ += Math.max(0,param1[0]);
         textFieldManager.setText(this.panel.txt_amountXP,_loc2_.toString());
      }
      
      private function onBattleChangeResources(param1:Object) : void
      {
         var _loc4_:TextField = null;
         var _loc5_:Number = NaN;
         var _loc2_:Number = Number(param1.A);
         var _loc3_:String = param1.T;
         switch(_loc3_)
         {
            case PARAM_SILICON:
               _loc4_ = this.panel.txt_amountSilicon;
               break;
            case PARAM_TITAN:
               _loc4_ = this.panel.txt_amountTitan;
               break;
            case PARAM_ENERGY:
               _loc4_ = this.panel.txt_amountEnergy;
               break;
            default:
               return;
         }
         _loc5_ = Number(_loc4_.text);
         _loc5_ = _loc5_ + Math.max(0,_loc2_);
         _loc4_.text = String(_loc5_);
      }
      
      private function onBattleChangeHonor(param1:int) : void
      {
         textFieldManager.setText(this.panel.txt_amountHonor,param1.toString());
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.x = disp.stage.stageWidth;
         }
      }
      
      public function get panel() : BattleResourceRewardPanel
      {
         return disp as BattleResourceRewardPanel;
      }
   }
}

