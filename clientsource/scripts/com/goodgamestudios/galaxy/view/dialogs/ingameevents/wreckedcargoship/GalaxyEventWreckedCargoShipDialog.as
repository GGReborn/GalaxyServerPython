package com.goodgamestudios.galaxy.view.dialogs.ingameevents.wreckedcargoship
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.ingameevents.proxy.WreckedCargoshipIngameEventProxy;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.ingameevents.*;
   import com.goodgamestudios.graphics.utils.MovieClipHelper;
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyEventWreckedCargoShipDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyEventWreckedCargoShipDialog";
      
      private var bgAsset:MovieClip;
      
      public function GalaxyEventWreckedCargoShipDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         loadBackGround("EventWrackedCargoShipDialog");
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.eventDialog.btn_cancel.textField,GenericTextIds.BUTTON_CANCEL);
         textFieldManager.saveAndSetText(this.eventDialog.mc_regular.btn_ok.textField,Constants_XML_Ids.WRACKEDCARGOSHIP_BTN_NONPAY);
         this.eventDialog.btn_cancel.toolTipText = {
            "t":Constants_XML_Ids.WRACKEDCARGOSHIP_TT_PAY_CANCEL,
            "p":[1]
         };
         this.eventDialog.mc_regular.btn_ok.toolTipText = Constants_XML_Ids.WRACKEDCARGOSHIP_TT_NONPAY;
         this.eventDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.eventDialog.mc_premium.btn_buy.cost = this.eventProxy.premiumCosts;
         this.eventDialog.mc_premium.btn_buy.toolTipText = Constants_XML_Ids.WRACKEDCARGOSHIP_TT_PAY;
         textFieldManager.saveAndSetText(this.eventDialog.mc_premium.btn_buy.textField,Constants_XML_Ids.WRACKEDCARGOSHIP_BTN_PAY);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         if(this.eventProxy.step == 1)
         {
            textFieldManager.saveAndSetText(this.eventDialog.txt_title,Constants_XML_Ids.WRACKEDCARGOSHIP_TITLE_PAY);
            textFieldManager.saveAndSetText(this.eventDialog.txt_copy,Constants_XML_Ids.WRACKEDCARGOSHIP_COPY_PAY);
         }
         else
         {
            textFieldManager.saveAndSetText(this.eventDialog.txt_title,Constants_XML_Ids.WRACKEDCARGOSHIP_TITLE_NONPAY);
            textFieldManager.saveAndSetText(this.eventDialog.txt_copy,Constants_XML_Ids.WRACKEDCARGOSHIP_COPY_NONPAY);
         }
         textFieldManager.saveAndSetText(this.eventDialog.txt_copy_2,Constants_XML_Ids.TERMS_REWARD);
         this.fillReward(this.eventProxy.step);
         this.setRewardBox();
      }
      
      override protected function onBackgroundLoaded(param1:IGoodgameClip) : void
      {
         super.onBackgroundLoaded(param1);
         this.bgAsset = (param1.asDisplayObject() as Sprite).getChildAt(0) as MovieClip;
         this.setRewardBox();
      }
      
      private function setRewardBox() : void
      {
         if(this.bgAsset)
         {
            if(this.eventProxy.step == 1)
            {
               this.bgAsset.premium.visible = true;
               this.bgAsset.normal.visible = false;
            }
            else
            {
               this.bgAsset.premium.visible = false;
               this.bgAsset.normal.visible = true;
            }
         }
      }
      
      private function fillReward(param1:int) : void
      {
         var _loc3_:MovieClip = null;
         var _loc6_:RewardVO = null;
         var _loc7_:MovieClip = null;
         var _loc8_:TextField = null;
         var _loc9_:MovieClip = null;
         var _loc2_:int = 1;
         var _loc4_:Number = 2;
         var _loc5_:Number = 2.5;
         if(param1 == 1)
         {
            this.eventDialog.btn_cancel.visible = true;
            this.eventDialog.mc_regular.visible = false;
            this.eventDialog.mc_premium.visible = true;
            _loc3_ = this.eventDialog.mc_premium;
         }
         else
         {
            this.eventDialog.btn_cancel.visible = false;
            this.eventDialog.mc_regular.visible = true;
            this.eventDialog.mc_premium.visible = false;
            _loc3_ = this.eventDialog.mc_regular;
         }
         for each(_loc6_ in this.eventProxy.rewardList)
         {
            _loc7_ = _loc3_["reward_icon_" + _loc2_] as MovieClip;
            _loc8_ = _loc3_["txt_reward_amount_" + _loc2_] as TextField;
            MovieClipHelper.clearMovieClip(_loc7_);
            _loc7_.addChild(_loc6_.icon);
            _loc9_ = _loc7_.getChildAt(0) as MovieClip;
            if(_loc2_ == 4)
            {
               _loc9_.scaleX = _loc9_.scaleY = _loc5_;
            }
            else
            {
               _loc9_.scaleX = _loc9_.scaleY = _loc4_;
            }
            _loc9_.toolTipText = _loc6_.toolTipProperty;
            textFieldManager.setText(_loc8_,String(_loc6_.rewardAmount));
            _loc2_++;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.eventDialog.btn_close:
               hide();
               break;
            case this.eventDialog.btn_cancel:
               this.eventProxy.sendConfirm(false);
               hide();
               break;
            case this.eventDialog.mc_regular.btn_ok:
            case this.eventDialog.mc_premium.btn_buy:
               this.eventProxy.sendConfirm();
               hide();
         }
      }
      
      protected function get eventProxy() : WreckedCargoshipIngameEventProxy
      {
         return this.eventProperties.eventProxy as WreckedCargoshipIngameEventProxy;
      }
      
      protected function get eventProperties() : GalaxyIngameEventDialogProperties
      {
         return properties as GalaxyIngameEventDialogProperties;
      }
      
      protected function get eventDialog() : EventWrackedCargoShip
      {
         return disp as EventWrackedCargoShip;
      }
   }
}

