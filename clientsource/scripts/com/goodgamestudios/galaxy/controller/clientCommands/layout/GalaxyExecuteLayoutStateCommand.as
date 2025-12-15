package com.goodgamestudios.galaxy.controller.clientCommands.layout
{
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.states.GalaxyLayoutState;
   import com.goodgamestudios.galaxy.view.states.UserStationBuildModeState;
   import com.goodgamestudios.galaxy.view.states.UserStationState;
   import com.goodgamestudios.utils.DictionaryUtil;
   
   public class GalaxyExecuteLayoutStateCommand extends SimpleCommand
   {
      
      private var state:GalaxyLayoutState;
      
      public function GalaxyExecuteLayoutStateCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc3_:GalaxyLayoutState = null;
         var _loc2_:int = int(param1[0]);
         if(DictionaryUtil.containsKey(GalaxyLayoutManager.stateDict,_loc2_))
         {
            _loc3_ = GalaxyLayoutManager.stateDict[_loc2_];
            if(this.state is UserStationState && _loc3_ is UserStationBuildModeState || this.state is UserStationBuildModeState && _loc3_ is UserStationState)
            {
               this.state = _loc3_;
               this.state.executeStateButKeepOldLayout();
            }
            else
            {
               this.state = _loc3_;
               this.state.executeState();
            }
            return;
         }
         throw new Error("STATE UNBEKANNT " + _loc2_);
      }
   }
}

