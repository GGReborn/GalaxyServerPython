package com.goodgamestudios.galaxy.view.dialogs.ingameevents.primeoffers.primeaction
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Assets;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class GalaxyEventPrimeActionDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyEventPrimeActionDialog";
      
      public function GalaxyEventPrimeActionDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.bgHolder.clear();
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_FILENAME);
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_EVENT_PRIME_ACTION_CLASS,_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         this.dialog.bgHolder.addChild(_loc2_ as DisplayObject);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_shop.toolTipText = Constants_XML_Ids.PRIME_ACTIONGLOBAL_TT_TEASER_PREMIUMSHOP;
         textFieldManager.registerTextField(this.dialog.txt_title,new LocalizationVO(Constants_XML_Ids.PRIME_ACTIONGLOBAL_TITLE));
         textFieldManager.registerTextField(this.dialog.txt_remaining,new LocalizationVO(Constants_XML_Ids.PRIME_ACTIONGLOBAL_COPY_COUNTDOWN));
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.registerTextField(this.dialog.btn_shop.textField,new LocalizationVO(Constants_XML_Ids.PRIME_ACTIONGLOBAL_BTN_TEASER_PREMIUMSHOP));
         textFieldManager.registerTextField(this.dialog.txt_copy,new LocalizationVO(Constants_XML_Ids.PRIME_ACTIONGLOBAL_COPY,[this.primeActionProperties.featureProxy.percentage]));
         var _loc1_:int = 0;
         while(_loc1_ < this.dialog.percentageDisplay.numChildren)
         {
            if(this.dialog.percentageDisplay.getChildAt(_loc1_) is TextField)
            {
               textFieldManager.registerTextField(this.dialog.percentageDisplay.getChildAt(_loc1_) as TextField,new LocalizationVO(GenericTextIds.VALUE_PERCENTAGE,[this.primeActionProperties.featureProxy.percentage]));
            }
            _loc1_++;
         }
         this.dialog.percentageDisplay.cacheAsBitmap = true;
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
         textFieldManager.registerTextField(this.dialog.txt_time,new TextVO(param1));
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_shop:
               hide();
               layoutManager.showPanel(GalaxyPremiumShopPanel.NAME);
         }
      }
      
      public function get dialog() : EventPrimeActionDialog
      {
         return disp as EventPrimeActionDialog;
      }
      
      public function get primeActionProperties() : GalaxyEventPrimeActionDialogProperties
      {
         return properties as GalaxyEventPrimeActionDialogProperties;
      }
   }
}

