package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSearchPlayerStationListVO extends BasicCommandVO
   {
      
      public var N:String;
      
      public function C2SSearchPlayerStationListVO(param1:String)
      {
         super();
         this.N = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SEARCH_PLAYER_STATION_LIST;
      }
   }
}

