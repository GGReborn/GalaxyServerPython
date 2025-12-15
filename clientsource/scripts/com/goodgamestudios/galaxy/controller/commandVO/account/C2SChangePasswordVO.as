package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SChangePasswordVO extends BasicCommandVO
   {
      
      public var OPW:String;
      
      public var NPW:String;
      
      public function C2SChangePasswordVO(param1:String, param2:String)
      {
         super();
         this.OPW = param1;
         this.NPW = param2;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHANGE_PASSWORD;
      }
   }
}

