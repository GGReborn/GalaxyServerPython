package com.goodgamestudios.galaxy.controller.serverCommands.outerspace
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.steps.SpyAndBattleAttackTutorialStep;
   import com.goodgamestudios.math.MathBase;
   
   public class GAACommand extends GalaxyCommand
   {
      
      public function GAACommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GET_STATIONS;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               if(GalaxyModel.tutorialData.active && GalaxyModel.tutorialData.currentStep is SpyAndBattleAttackTutorialStep)
               {
                  this.createTutorialOuterSpace(_loc3_);
                  return true;
               }
               GalaxyModel.ownerData.parseOwnerList(_loc3_.OI);
               GalaxyModel.outerSpaceSectorData.parseStationsInfos(_loc3_.SI,BaseType.PVP);
               GalaxyModel.outerSpaceSectorData.parseStationsInfos(_loc3_.PVE,BaseType.PVE);
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      private function createTutorialOuterSpace(param1:Object) : void
      {
         var _loc4_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc2_:Object = {
            "ID":int.MAX_VALUE,
            "OID":GalaxyModel.userData.playerID,
            "SN":"",
            "SPS":SharedBalancing.NOOB_PROTECTION_SECONDS,
            "T":1,
            "X":GalaxyModel.stationData.stationInfo.x,
            "Y":GalaxyModel.stationData.stationInfo.y
         };
         var _loc3_:Array = param1.PVE;
         var _loc5_:int = int.MAX_VALUE;
         for each(_loc6_ in _loc3_)
         {
            _loc8_ = MathBase.distance(_loc2_.X,_loc6_.X,_loc2_.Y,_loc6_.Y);
            if(_loc8_ < _loc5_)
            {
               _loc4_ = _loc6_;
               _loc5_ = _loc8_;
            }
         }
         _loc7_ = _loc4_;
         _loc7_.ID = int(SharedConstants.TUTORIAL_PVE_BASE);
         _loc7_.L = 1;
         _loc7_.X = _loc2_.X + 40;
         _loc7_.Y = _loc2_.Y + 20;
         GalaxyModel.ownerData.parseOwnerList([]);
         GalaxyModel.outerSpaceSectorData.parseStationsInfos([_loc2_],BaseType.PVP);
         GalaxyModel.outerSpaceSectorData.parseStationsInfos([_loc7_],BaseType.PVE);
      }
   }
}

