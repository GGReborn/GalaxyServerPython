package com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primetime
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyEventPrimeTimeDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyEventPrimeTimeDialog";
      
      public function GalaxyEventPrimeTimeDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.assetHolder.clear();
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("PrimeTimeMoneyAsset");
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal("PrimeTimeMoneyAsset",_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         this.dialog.assetHolder.addChild(_loc2_ as DisplayObject);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_yes.toolTipText = Constants_XML_Ids.PRIMETIME_BTN;
         textFieldManager.registerTextField(this.dialog.txt_header,new LocalizationVO(GenericTextIds.PAYMENT_PRIMETIME_TITLE));
         textFieldManager.registerTextField(this.dialog.txt_copy1,new LocalizationVO(GenericTextIds.PAYMENT_PRIMETIME_COPY_1));
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.registerTextField(this.dialog.btn_yes.textField,new LocalizationVO(Constants_XML_Ids.PRIMETIME_BTN));
         textFieldManager.registerTextField(this.dialog.txt_bonus,new LocalizationVO(GenericTextIds.PAYMENT_PROMOTION_BONUS,[this.primeActionProperties.featureProxy.percentage]));
         textFieldManager.registerTextField(this.dialog.txt_copy2,new LocalizationVO(GenericTextIds.PAYMENT_PRIMETIME_COPY_2,[this.primeActionProperties.featureProxy.remainingDurationMinuteTimeString,this.primeActionProperties.featureProxy.percentage,Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY]));
         textFieldManager.registerTextField(this.dialog.txt_copy3,new LocalizationVO(GenericTextIds.PAYMENT_PRIMETIME_COPY_3,[this.examplePremiumValue,Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY,this.examplePremiumValue + this.examplePremiumValue * this.primeActionProperties.featureProxy.percentage / 100]));
         this.dialog.txt_copy2.y = this.dialog.txt_copy1.y + this.dialog.txt_copy1.textHeight + 5;
         this.dialog.txt_copy3.y = this.dialog.txt_copy2.y + this.dialog.txt_copy2.textHeight + 5;
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.primeActionProperties.featureProxy.timerChangedSignal.add(this.onChangeTime);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.primeActionProperties.featureProxy.timerChangedSignal.remove(this.onChangeTime);
         super.removeEventsOnHide();
      }
      
      private function onChangeTime(param1:String) : void
      {
         textFieldManager.registerTextField(this.dialog.txt_remainingTime,new TextVO(param1));
      }
      
      private function get examplePremiumValue() : Number
      {
         return 15000;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_yes:
               hide();
               controller.addExtraGold();
         }
      }
      
      public function get dialog() : EventPrimeTimeDialog
      {
         return disp as EventPrimeTimeDialog;
      }
      
      public function get primeActionProperties() : GalaxyEventPrimeTimeDialogProperties
      {
         return properties as GalaxyEventPrimeTimeDialogProperties;
      }
   }
}

