package com.goodgamestudios.galaxy.view.panels.dailyquest.dailymission
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.quest.C2SQuestRewardConfirmedVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.model.components.quest.condition.AbstractCondition;
   import com.goodgamestudios.galaxy.model.components.quest.condition.DailyQuestPointsOwnCondition;
   import com.goodgamestudios.galaxy.model.components.quest.proxy.DailyRewardQuestProxy;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.events.MouseEvent;
   
   public class GalaxyDailyQuestRewardItem
   {
      
      private var rewardItemContainer:DailyQuestRewardItemContainer;
      
      private var _questProxy:DailyRewardQuestProxy;
      
      public function GalaxyDailyQuestRewardItem()
      {
         super();
      }
      
      public function setItem(param1:DailyRewardQuestProxy, param2:DailyQuestRewardItemContainer) : void
      {
         var _loc3_:int = 0;
         var _loc4_:AbstractCondition = null;
         this._questProxy = param1;
         this.rewardItemContainer = param2;
         this.rewardItemContainer.btn_confirm.visible = false;
         this.rewardItemContainer.icon_check.visible = false;
         for each(_loc4_ in this._questProxy.conditions)
         {
            if(_loc4_ is DailyQuestPointsOwnCondition)
            {
               _loc3_ = (_loc4_ as DailyQuestPointsOwnCondition).requiredValue;
            }
         }
         this.textfieldManager.saveAndSetText(this.rewardItemContainer.txt_needed_score,Constants_XML_Ids.DAILYMISSION_COPY_POINTS_NEEDED,[_loc3_]);
         if(param1.isConfirmed)
         {
            this.rewardItemContainer.icon_check.visible = true;
            this.rewardItemContainer.icon_check.toolTipText = Constants_XML_Ids.TERMS_TT_COLLECT_REWARD_COLLECTED;
         }
         else
         {
            this.rewardItemContainer.btn_confirm.visible = true;
            if(param1.isDone)
            {
               this.rewardItemContainer.btn_confirm.enableButton = true;
               this.rewardItemContainer.btn_confirm.playBlinkAnimation();
               this.rewardItemContainer.btn_confirm.toolTipText = Constants_XML_Ids.BUTTONS_BTN_COLLECT;
            }
            else
            {
               this.rewardItemContainer.btn_confirm.toolTipText = Constants_XML_Ids.DAILYMISSION_TT_POINTS_NEEDED + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc3_;
               this.rewardItemContainer.btn_confirm.enableButton = false;
            }
         }
         if(!this.rewardItemContainer.btn_confirm.hasEventListener(MouseEvent.CLICK))
         {
            this.rewardItemContainer.btn_confirm.addEventListener(MouseEvent.CLICK,this.onClickConfirmBtn);
         }
         this.setRewardItems(param1);
      }
      
      private function setRewardItems(param1:DailyRewardQuestProxy) : void
      {
         var _loc4_:RewardVO = null;
         var _loc5_:DailyQuestRewardItem = null;
         var _loc2_:Vector.<RewardVO> = param1.rewards;
         this.setItemsUnvisible();
         var _loc3_:int = 0;
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = this.item(_loc3_);
            _loc5_.visible = true;
            this.textfieldManager.setText(_loc5_.txt_value,String(_loc4_.rewardAmount));
            _loc5_.blend.visible = param1.isConfirmed;
            _loc5_.assetHolder.clear();
            _loc5_.assetHolder.addChild(_loc4_.icon);
            _loc5_.assetHolder.scaleX = 1;
            _loc5_.assetHolder.scaleY = 1;
            _loc5_.toolTipText = _loc4_.toolTipProperty;
            _loc5_.assetHolder.mouseEnabled = false;
            _loc5_.assetHolder.mouseChildren = false;
            _loc5_.mouseChildren = false;
            _loc3_++;
         }
      }
      
      private function setItemsUnvisible() : void
      {
         var _loc1_:int = 0;
         while(this.item(_loc1_))
         {
            this.item(_loc1_).visible = false;
            _loc1_++;
         }
      }
      
      public function reset() : void
      {
         if(this.rewardItemContainer)
         {
            this.rewardItemContainer.btn_confirm.removeEventListener(MouseEvent.CLICK,this.onClickConfirmBtn);
            this.rewardItemContainer = null;
         }
         this._questProxy = null;
      }
      
      private function onClickConfirmBtn(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         this.rewardItemContainer.btn_confirm.enableButton = false;
         var _loc2_:Object = new Object();
         _loc2_.QID = this._questProxy.wodId;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SQuestRewardConfirmedVO(_loc2_));
      }
      
      private function item(param1:int) : DailyQuestRewardItem
      {
         return this.rewardItemContainer["item" + param1] as DailyQuestRewardItem;
      }
      
      private function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

