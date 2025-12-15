package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetOwnerInfoVO extends BasicCommandVO
   {
      
      public var PID:int;
      
      public function C2SGetOwnerInfoVO(param1:Object)
      {
         super();
         this.PID = param1.PID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_OWNER_INFO;
      }
   }
}

