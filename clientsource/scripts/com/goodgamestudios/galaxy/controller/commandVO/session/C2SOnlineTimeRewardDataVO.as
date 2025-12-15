package com.goodgamestudios.galaxy.controller.commandVO.session
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SOnlineTimeRewardDataVO extends BasicCommandVO
   {
      
      public function C2SOnlineTimeRewardDataVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_ONLINE_TIME_REWARD_DATA;
      }
   }
}

