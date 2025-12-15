package com.goodgamestudios.galaxy.controller.commandVO.ranking
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SRankingPlayerCommandVO extends BasicCommandVO
   {
      
      public var SV:String;
      
      public var OB:int;
      
      public var XT:int;
      
      public var BT:int;
      
      public var HT:int;
      
      public function C2SRankingPlayerCommandVO(param1:Object)
      {
         super();
         this.SV = param1.SV;
         this.OB = param1.OB;
         this.XT = param1.XT;
         this.BT = param1.BT;
         this.HT = param1.HT;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_RANKING_PLAYER;
      }
   }
}

