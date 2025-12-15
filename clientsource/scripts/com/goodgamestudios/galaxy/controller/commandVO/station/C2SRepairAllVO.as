package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SRepairAllVO extends BasicCommandVO
   {
      
      public var BID:int;
      
      public function C2SRepairAllVO(param1:Object)
      {
         super();
         this.BID = param1.BID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_REPAIR_ALL;
      }
   }
}

