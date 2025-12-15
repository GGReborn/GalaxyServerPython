package com.goodgamestudios.galaxy.controller.commandVO.management
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SChangeFactionVO extends BasicCommandVO
   {
      
      public var FID:int;
      
      public function C2SChangeFactionVO(param1:Object)
      {
         super();
         this.FID = param1.FID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CHANGE_FACTION;
      }
   }
}

