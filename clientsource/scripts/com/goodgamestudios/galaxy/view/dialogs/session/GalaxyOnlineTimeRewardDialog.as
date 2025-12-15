package com.goodgamestudios.galaxy.view.dialogs.session
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.session.C2SOnlineTimeRewardPickupVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.session.properties.GalaxyOnlineTimeRewardDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyOnlineTimeRewardDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyOnlineTimeRewardDialog";
      
      public function GalaxyOnlineTimeRewardDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_ok.toolTipText = Constants_XML_Ids.ONLINESESSION_TT_BONUSDIALOG_READY_BUTTON;
         WodPicHelper.addWodPicWithClassName("Npc_3",this.dialog.npcHolder,0,0,1,true);
      }
      
      override public function show() : void
      {
         var _loc4_:OnlineTimeRewardContainer = null;
         var _loc5_:RewardVO = null;
         var _loc6_:MovieClip = null;
         super.show();
         this.fillDialog();
         var _loc1_:int = 3;
         var _loc2_:int = int(this.dialogProperties.onlineTimeRewardVO.rewards.length);
         var _loc3_:int = 1;
         while(_loc3_ <= _loc1_)
         {
            _loc4_ = this.dialog["reward" + _loc3_] as OnlineTimeRewardContainer;
            if(_loc2_ >= _loc3_)
            {
               _loc5_ = this.dialogProperties.onlineTimeRewardVO.rewards[_loc3_ - 1];
               _loc4_.visible = true;
               _loc4_.rewardHolder.clear();
               _loc6_ = _loc5_.icon as MovieClip;
               _loc6_.scaleX = _loc6_.scaleY = 2;
               _loc4_.rewardHolder.addChild(_loc6_);
               _loc6_.toolTipText = _loc5_.toolTipProperty;
               _loc4_.boosterTypeHolder.visible = false;
               textFieldManager.setText(_loc4_.txt_amount,String(_loc5_.rewardAmount));
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc3_++;
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.sessionData.currentOnlineTimeReward.pickedUpSignal.add(this.onOnlineTimeRewardPickedup);
         GalaxyModel.sessionData.currentOnlineTimeReward.timerChangedSignal.add(this.onOnlineTimeTimerChanged);
         GalaxyModel.sessionData.currentOnlineTimeReward.readySignal.add(this.onOnlineTimeRewardReady);
      }
      
      override public function removeEventsOnHide() : void
      {
         if(GalaxyModel.sessionData.currentOnlineTimeReward)
         {
            GalaxyModel.sessionData.currentOnlineTimeReward.pickedUpSignal.remove(this.onOnlineTimeRewardPickedup);
            GalaxyModel.sessionData.currentOnlineTimeReward.timerChangedSignal.remove(this.onOnlineTimeTimerChanged);
            GalaxyModel.sessionData.currentOnlineTimeReward.readySignal.remove(this.onOnlineTimeRewardReady);
         }
         super.removeEventsOnHide();
      }
      
      private function fillDialog() : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.ONLINESESSION_TITLE_BONUSDIALOG);
         textFieldManager.saveAndSetText(this.dialog.txt_reward,Constants_XML_Ids.TERMS_REWARD);
         this.dialog.btn_ok.enableButton = true;
         textFieldManager.saveAndSetText(this.dialog.btn_ok.textField,Constants_XML_Ids.ONLINESESSION_BUTTON_COLLECT);
         if(this.dialogProperties.onlineTimeRewardVO.ready)
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.ONLINESESSION_COPY_BONUSDIALOG_READY);
            this.dialog.counter.visible = false;
            this.dialog.btn_ok.visible = true;
            GalaxyModel.sessionData.currentOnlineTimeReward.timerChangedSignal.remove(this.onOnlineTimeTimerChanged);
         }
         else
         {
            textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.ONLINESESSION_COPY_BONUSDIALOG_WAIT);
            this.dialog.btn_ok.visible = false;
         }
      }
      
      private function onOnlineTimeRewardPickedup() : void
      {
         hide();
      }
      
      private function onOnlineTimeTimerChanged(param1:String) : void
      {
         this.dialog.counter.visible = true;
         textFieldManager.setText(this.dialog.counter.txt_timer,param1,false);
      }
      
      private function onOnlineTimeRewardReady() : void
      {
         this.fillDialog();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_ok:
               this.pickupReward();
         }
      }
      
      private function pickupReward() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SOnlineTimeRewardPickupVO());
         this.dialog.btn_ok.enableButton = false;
      }
      
      private function get dialogProperties() : GalaxyOnlineTimeRewardDialogProperties
      {
         return properties as GalaxyOnlineTimeRewardDialogProperties;
      }
      
      private function get dialog() : OnlineTimeRewardDialog
      {
         return disp as OnlineTimeRewardDialog;
      }
   }
}

