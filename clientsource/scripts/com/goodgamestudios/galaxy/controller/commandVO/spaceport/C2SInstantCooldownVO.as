package com.goodgamestudios.galaxy.controller.commandVO.spaceport
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SInstantCooldownVO extends BasicCommandVO
   {
      
      public var SID:Number;
      
      public function C2SInstantCooldownVO(param1:Object)
      {
         super();
         this.SID = param1.SID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SPACEPORT_INSTANT_COOLDOWN;
      }
   }
}

