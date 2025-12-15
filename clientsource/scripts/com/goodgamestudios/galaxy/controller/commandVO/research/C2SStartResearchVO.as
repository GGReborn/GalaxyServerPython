package com.goodgamestudios.galaxy.controller.commandVO.research
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SStartResearchVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var I:Boolean;
      
      public var UAP:Boolean;
      
      public function C2SStartResearchVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.I = param1.I;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_START_RESEARCH;
      }
   }
}

