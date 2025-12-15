package com.goodgamestudios.galaxy.controller.commandVO.userdata
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetSecondsTillMidnightVO extends BasicCommandVO
   {
      
      public function C2SGetSecondsTillMidnightVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_SECONDS_TILL_MIDNIGHT;
      }
   }
}

