package com.goodgamestudios.galaxy.controller.commandVO.cheat
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCheatVO extends BasicCommandVO
   {
      
      public var C:String;
      
      public function C2SCheatVO(param1:Object)
      {
         super();
         this.C = param1.C;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHEAT;
      }
   }
}

