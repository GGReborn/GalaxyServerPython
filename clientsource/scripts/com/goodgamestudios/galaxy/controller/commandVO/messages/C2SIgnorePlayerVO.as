package com.goodgamestudios.galaxy.controller.commandVO.messages
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SIgnorePlayerVO extends BasicCommandVO
   {
      
      public var IPID:int;
      
      public var IGN:Boolean;
      
      public function C2SIgnorePlayerVO(param1:Object)
      {
         super();
         this.IPID = param1.IPID;
         this.IGN = param1.IGN;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_IGNORE_PLAYER;
      }
   }
}

