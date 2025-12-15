package com.goodgamestudios.basic.controller.clientCommands
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.SimpleCommand;
   
   public class BasicVerifyPlayerMailCommand extends SimpleCommand
   {
      
      private var ALL_OK:int = 0;
      
      private var GENERAL_ERROR:int = 1;
      
      private var FEATURE_NOT_AVAILABLE:int = 2;
      
      private var EMAIL_ALREADY_VERIFIED:int = 3;
      
      private var EMAIL_ALREADY_IN_USE:int = 4;
      
      private var EMAIL_BLOCKED:int = 5;
      
      private var EMAIL_INVALID:int = 6;
      
      private var EMAIL_TOO_LONG:int = 7;
      
      private var errorCode:int;
      
      public function BasicVerifyPlayerMailCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      public static function sendMessage(param1:String) : void
      {
         var _loc2_:Object = {"MAIL":param1};
         BasicModel.smartfoxClient.sendMessage(BasicSmartfoxConstants.C2S_VERIFY_PLAYER_MAIL_EVENT,[com.adobe.serialization.json.JSON.encode(_loc2_)]);
      }
      
      override public function execute(param1:Object = null) : void
      {
         this.errorCode = param1 as int;
         switch(this.errorCode)
         {
            case this.ALL_OK:
               this.all_ok();
               break;
            case this.GENERAL_ERROR:
               this.general_error();
               break;
            case this.FEATURE_NOT_AVAILABLE:
               this.feature_not_available();
               break;
            case this.EMAIL_ALREADY_VERIFIED:
               this.email_already_verified();
               break;
            case this.EMAIL_ALREADY_IN_USE:
               this.email_already_in_use();
               break;
            case this.EMAIL_BLOCKED:
               this.email_blocked();
               break;
            case this.EMAIL_INVALID:
               this.email_invalid();
               break;
            case this.EMAIL_TOO_LONG:
               break;
            default:
               this.general_error();
         }
      }
      
      protected function all_ok() : void
      {
      }
      
      protected function general_error() : void
      {
      }
      
      protected function feature_not_available() : void
      {
      }
      
      protected function email_already_verified() : void
      {
      }
      
      protected function email_already_in_use() : void
      {
      }
      
      protected function email_blocked() : void
      {
      }
      
      protected function email_invalid() : void
      {
      }
      
      protected function email_too_long() : void
      {
      }
   }
}

