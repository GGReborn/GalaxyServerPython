package com.goodgamestudios.galaxy.controller.commandVO.tutorial
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSetTutorialStepVO extends BasicCommandVO
   {
      
      public var S:int;
      
      public function C2SSetTutorialStepVO(param1:Object)
      {
         super();
         this.S = param1.S;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_TUTORIAL_STEP_DONE;
      }
   }
}

