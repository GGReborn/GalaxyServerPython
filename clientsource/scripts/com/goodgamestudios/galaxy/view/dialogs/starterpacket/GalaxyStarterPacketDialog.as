package com.goodgamestudios.galaxy.view.dialogs.starterpacket
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.configurablefeature.C2SStarterPacketBuyVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.starterpacket.GalaxyStarterPacketProperties;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyStarterPacketDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyStarterPacketDialog";
      
      public function GalaxyStarterPacketDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.STARTERPACK_TITLE_BUY_PACK);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.STARTERPACK_COPY_BUY_PACK);
         textFieldManager.saveAndSetText(this.dialog.txt_timerCopy,Constants_XML_Ids.STARTERPACK_COPY_BUY_PACK_END);
         textFieldManager.saveAndSetText(this.dialog.txt_content,Constants_XML_Ids.STARTERPACK_COPY_BUY_CONTENT);
         this.dialog.btn_buy.toolTipText = Constants_XML_Ids.STARTERPACK_TT_BUY_PACK;
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         this.dialog.btn_buy.cost = this.featureProperties.featureProxy.starterPackageVO.packetCost;
         textFieldManager.saveAndSetText(this.dialog.btn_buy.textField,Constants_XML_Ids.BUTTONS_BTN_BUY);
         WodPicHelper.addWodPicWithClassName("Npc_1_" + GalaxyModel.ownerData.getOwnInfoVO().factionId + "_Preview",this.dialog.npcHolder,0,0,1,true);
         this.fillContent();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.featureProperties.featureProxy.timerChangedSignal.add(this.onChangeTime);
      }
      
      override public function hide() : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         this.featureProperties.featureProxy.timerChangedSignal.remove(this.onChangeTime);
         super.removeEventsOnHide();
      }
      
      private function fillContent() : void
      {
         var _loc4_:OnlineTimeRewardContainer = null;
         var _loc5_:RewardVO = null;
         var _loc6_:MovieClip = null;
         var _loc1_:int = 4;
         var _loc2_:int = int(this.featureProperties.featureProxy.starterPackageVO.rewards.length);
         var _loc3_:int = 1;
         while(_loc3_ <= _loc1_)
         {
            _loc4_ = this.dialog["reward" + _loc3_] as OnlineTimeRewardContainer;
            if(_loc2_ >= _loc3_)
            {
               _loc5_ = this.featureProperties.featureProxy.starterPackageVO.rewards[_loc3_ - 1];
               _loc4_.visible = true;
               _loc4_.rewardHolder.clear();
               _loc4_.rewardHolder.scaleX = _loc4_.rewardHolder.scaleY = 1;
               _loc6_ = _loc5_.icon as MovieClip;
               _loc4_.rewardHolder.addChild(_loc6_);
               _loc4_.rewardHolder.scaleToFit(80,80);
               _loc6_.toolTipText = _loc5_.toolTipProperty;
               _loc4_.boosterTypeHolder.visible = false;
               textFieldManager.setText(_loc4_.txt_amount,"x" + String(_loc5_.rewardAmount));
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
      }
      
      private function onChangeTime(param1:String) : void
      {
         textFieldManager.setText(this.dialog.txt_timer,param1);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_buy:
               GalaxyModel.smartfoxClient.sendCommandVO(new C2SStarterPacketBuyVO());
               this.hide();
               break;
            case this.dialog.btn_close:
               this.hide();
         }
      }
      
      protected function get featureProperties() : GalaxyStarterPacketProperties
      {
         return properties as GalaxyStarterPacketProperties;
      }
      
      private function get dialog() : StarterPacketDialog
      {
         return disp as StarterPacketDialog;
      }
   }
}

