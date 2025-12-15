package com.goodgamestudios.galaxy.controller.clientCommands.honor
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.utils.getTimer;
   
   public class GalaxyHonorNextTeaserShowCommand extends SimpleCommand
   {
      
      public function GalaxyHonorNextTeaserShowCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         super.execute(param1);
         var _loc2_:int = GalaxyModel.honorTeaserData.teaserIndex;
         if(GalaxyModel.honorTeaserData.teaserTimeArray.length <= _loc2_)
         {
            GalaxyModel.honorTeaserData.isTeaserShowOver = true;
            return;
         }
         var _loc3_:int = GalaxyModel.honorTeaserData.teaserTimeArray[_loc2_];
         GalaxyModel.honorTeaserData.restTimeInMilliSeconds = _loc3_ + getTimer();
         ++GalaxyModel.honorTeaserData.teaserIndex;
      }
   }
}

