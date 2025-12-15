package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetSectorStationListVO extends BasicCommandVO
   {
      
      public var BID:int;
      
      public var LID:int;
      
      public function C2SGetSectorStationListVO(param1:int, param2:int)
      {
         super();
         this.BID = param1;
         this.LID = param2;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_SECTOR_STATON_LIST;
      }
   }
}

