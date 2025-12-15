package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SJoinStationVO extends BasicCommandVO
   {
      
      public static const MY_STATION:int = -1;
      
      public var SID:int;
      
      public function C2SJoinStationVO(param1:int = -1)
      {
         super();
         this.SID = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_JOIN_STATION;
      }
   }
}

