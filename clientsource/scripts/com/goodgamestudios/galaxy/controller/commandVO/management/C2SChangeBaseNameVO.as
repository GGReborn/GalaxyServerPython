package com.goodgamestudios.galaxy.controller.commandVO.management
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SChangeBaseNameVO extends BasicCommandVO
   {
      
      public var SID:int;
      
      public var BN:String;
      
      public function C2SChangeBaseNameVO(param1:Object)
      {
         super();
         this.SID = param1.SID;
         this.BN = param1.BN;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHANGE_BASE_NAME;
      }
   }
}

