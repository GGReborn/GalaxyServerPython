package com.goodgamestudios.basic.controller.clientCommands
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.controller.commands.CMTCommand;
   import com.goodgamestudios.basic.controller.commands.GCHCommand;
   import com.goodgamestudios.basic.controller.commands.GFLCommand;
   import com.goodgamestudios.basic.controller.commands.LPPCommand;
   import com.goodgamestudios.basic.controller.commands.NCHCommand;
   import com.goodgamestudios.basic.controller.commands.NFOCommand;
   import com.goodgamestudios.basic.controller.commands.SMSCommand;
   import com.goodgamestudios.basic.controller.commands.VPMCommand;
   import com.goodgamestudios.commanding.SimpleCommand;
   import flash.utils.Dictionary;
   
   public class BasicInitServerCommands extends SimpleCommand
   {
      
      protected var commandDict:Dictionary = BasicController.commandDict;
      
      public function BasicInitServerCommands()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:Dictionary = BasicController.commandDict;
         _loc2_[BasicSmartfoxConstants.S2C_CASH_HASH] = new GCHCommand();
         _loc2_[BasicSmartfoxConstants.S2C_NEW_CASH_HASH] = new NCHCommand();
         _loc2_[BasicSmartfoxConstants.S2C_GET_FORUM_LOGIN_DATA] = new GFLCommand();
         _loc2_[BasicSmartfoxConstants.S2C_SERVER_MESSAGE] = new SMSCommand();
         _loc2_[BasicSmartfoxConstants.S2C_COMA_TEASER] = new CMTCommand();
         _loc2_[BasicSmartfoxConstants.S2C_SERVER_INFO_EVENT] = new NFOCommand();
         _loc2_[BasicSmartfoxConstants.S2C_VERIFY_PLAYER_MAIL_EVENT] = new VPMCommand();
         _loc2_[BasicSmartfoxConstants.S2C_LOST_PASSWORD_EVENT] = new LPPCommand();
      }
   }
}

