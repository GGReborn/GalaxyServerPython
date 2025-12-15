package com.goodgamestudios.galaxy.controller.clientCommands.layout
{
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.states.AttackState;
   import com.goodgamestudios.galaxy.view.states.ConnectState;
   import com.goodgamestudios.galaxy.view.states.LoadItemsState;
   import com.goodgamestudios.galaxy.view.states.LoginState;
   import com.goodgamestudios.galaxy.view.states.OtherStationState;
   import com.goodgamestudios.galaxy.view.states.OuterSpaceSectorState;
   import com.goodgamestudios.galaxy.view.states.PveStationState;
   import com.goodgamestudios.galaxy.view.states.TutorialStartState;
   import com.goodgamestudios.galaxy.view.states.UserStationBuildModeState;
   import com.goodgamestudios.galaxy.view.states.UserStationInAttackState;
   import com.goodgamestudios.galaxy.view.states.UserStationState;
   import flash.utils.Dictionary;
   
   public class GalaxyInitLayoutStatesCommand extends SimpleCommand
   {
      
      public function GalaxyInitLayoutStatesCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:Dictionary = GalaxyLayoutManager.stateDict;
         _loc2_[BasicLayoutManager.STATE_LOAD_ITEMS] = new LoadItemsState();
         _loc2_[BasicLayoutManager.STATE_CONNECT] = new ConnectState();
         _loc2_[BasicLayoutManager.STATE_LOGIN] = new LoginState();
         _loc2_[Constants_LayoutStates.STATE_TUTORIAL_START] = new TutorialStartState();
         _loc2_[Constants_LayoutStates.STATE_USER_STATION] = new UserStationState();
         _loc2_[Constants_LayoutStates.STATE_USER_STATION_IN_ATTACK] = new UserStationInAttackState();
         _loc2_[Constants_LayoutStates.STATE_USER_STATION_BUILD_MODE] = new UserStationBuildModeState();
         _loc2_[Constants_LayoutStates.STATE_OTHER_STATION] = new OtherStationState();
         _loc2_[Constants_LayoutStates.STATE_PVE_STATION] = new PveStationState();
         _loc2_[Constants_LayoutStates.STATE_ATTACK] = new AttackState();
         _loc2_[Constants_LayoutStates.STATE_OUTERSPACESECTOR] = new OuterSpaceSectorState();
      }
   }
}

