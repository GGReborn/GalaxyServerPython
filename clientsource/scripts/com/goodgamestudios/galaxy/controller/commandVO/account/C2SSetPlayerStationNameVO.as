package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSetPlayerStationNameVO extends BasicCommandVO
   {
      
      public var SN:String;
      
      public function C2SSetPlayerStationNameVO(param1:String)
      {
         super();
         this.SN = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SET_PLAYER_STATIONNAME;
      }
   }
}

