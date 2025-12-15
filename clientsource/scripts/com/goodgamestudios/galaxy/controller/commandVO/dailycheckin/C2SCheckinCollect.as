package com.goodgamestudios.galaxy.controller.commandVO.dailycheckin
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCheckinCollect extends BasicCommandVO
   {
      
      public var ID:int;
      
      public function C2SCheckinCollect(param1:Object)
      {
         super();
         this.ID = param1.ID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHECKIN_COLLECT;
      }
   }
}

