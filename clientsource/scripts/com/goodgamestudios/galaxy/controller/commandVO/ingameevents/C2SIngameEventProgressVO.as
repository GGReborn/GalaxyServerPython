package com.goodgamestudios.galaxy.controller.commandVO.ingameevents
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SIngameEventProgressVO extends BasicCommandVO
   {
      
      public function C2SIngameEventProgressVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_INGAMEEVENT_PROGRESS;
      }
   }
}

