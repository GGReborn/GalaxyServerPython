package com.goodgamestudios.basic.controller.clientCommands
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.SimpleCommand;
   
   public class BasicLostPasswordCommand extends SimpleCommand
   {
      
      private var ALL_OK:int = 0;
      
      private var GENERAL_ERROR:int = 1;
      
      private var PLAYER_NOT_FOUND:int = 2;
      
      private var errorCode:int;
      
      public function BasicLostPasswordCommand(param1:Boolean = false)
      {
         super(param1);
      }
      
      public static function sendMessage(param1:String) : void
      {
         var _loc2_:Object = {"MAIL":param1};
         BasicModel.smartfoxClient.sendMessage(BasicSmartfoxConstants.C2S_LOST_PASSWORD_EVENT,[com.adobe.serialization.json.JSON.encode(_loc2_)]);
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
            case this.PLAYER_NOT_FOUND:
               this.player_not_found();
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
      
      protected function player_not_found() : void
      {
      }
   }
}

