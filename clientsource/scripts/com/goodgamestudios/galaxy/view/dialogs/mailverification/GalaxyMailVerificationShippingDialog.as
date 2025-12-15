package com.goodgamestudios.galaxy.view.dialogs.mailverification
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Assets;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.rendering.clip.GoodgameDisplayObjectClipExternal;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyMailVerificationShippingDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyMailVerificationShippingDialog";
      
      public function GalaxyMailVerificationShippingDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.notificationDialog.content.bg.clear();
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_FILENAME);
         var _loc2_:GoodgameDisplayObjectClipExternal = new GoodgameDisplayObjectClipExternal(Constants_Assets.GALAXY_ASTEROID_STAR_ASSET_MAIL_CLASS,_loc1_,null,Constants_Basic.FRAME_RATE,false,null,false,Constants_LoadingPriority.LOADING_PRIORITY_TOP);
         this.notificationDialog.content.bg.addChild(_loc2_ as DisplayObject);
      }
      
      override protected function applyProperties() : void
      {
         textFieldManager.registerTextField(this.notificationDialog.content.txt_title,new LocalizationVO(Constants_XML_Ids.EMAILVERIFICATION_COPY_ICON));
         textFieldManager.registerTextField(this.notificationDialog.content.txt_copy,new LocalizationVO(Constants_XML_Ids.EMAILVERIFICATION_COPY_VERIFICATE_EMAIL_SEND));
         textFieldManager.registerTextField(this.notificationDialog.content.txt_copy2,new LocalizationVO(Constants_XML_Ids.EMAILVERIFICATION_COPY_SUCCESS));
         textFieldManager.registerTextField(this.notificationDialog.content.txt_copy3,new LocalizationVO(Constants_XML_Ids.EMAILVERIFICATION_COPY_NEW_LOGIN));
         this.notificationDialog.content.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
      }
      
      override public function show() : void
      {
         super.show();
         this.notificationDialog.gotoAndPlay(1);
         textFieldManager.saveAndSetText(this.notificationDialog.content.btn_ok.textField,GenericTextIds.BUTTON_OKAY);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.notificationDialog.content.btn_close:
            case this.notificationDialog.content.btn_ok:
               hide();
         }
      }
      
      protected function get notificationDialog() : MailVerificationShippingDialog
      {
         return disp as MailVerificationShippingDialog;
      }
   }
}

