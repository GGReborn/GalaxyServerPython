package com.goodgamestudios.galaxy.view.ingameuicomponents.iso
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BuildingState;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.Sprite;
   
   public class RingMenuProgressBarHandler
   {
      
      private var disp:Sprite;
      
      private var isNeeded:Boolean;
      
      private var buildingVO:GalaxyWorldObjectVO;
      
      public function RingMenuProgressBarHandler(param1:Sprite)
      {
         super();
         this.disp = param1;
      }
      
      public function init(param1:GalaxyWorldObjectVO) : void
      {
         this.buildingVO = param1;
         this.showProgressBar();
         this.isNeeded = false;
         this.hide();
         var _loc2_:BuildComponent = param1.getComponent(BuildComponent.TYPE) as BuildComponent;
         if(_loc2_.inBuildProgress || _loc2_.inRepairProgress)
         {
            this.isNeeded = true;
            _loc2_.buildProgressSignal.add(this.onBuildProgress);
            _loc2_.buildStateSignal.addOnce(this.onBuildComplete);
            this.setBuildProgress(_loc2_);
            return;
         }
         var _loc3_:String = param1.name;
         if(_loc3_ == GalaxyWorldObjectCreator.NAME_TECH)
         {
            this.isNeeded = true;
            if(GalaxyModel.researchData.inProgress)
            {
               this.setResearchProgress();
               GalaxyModel.researchData.changeResearchProgressSignal.add(this.onResearchProgress);
            }
            else
            {
               this.textFieldManager.saveAndSetText(this.progressBarInfo.txt_time,Constants_XML_Ids.RINGMENU_TT_INACTIVE);
               this.hideProgressBar();
            }
            return;
         }
         if(_loc3_ == GalaxyWorldObjectCreator.NAME_SHIPYARD)
         {
            this.isNeeded = true;
            if(GalaxyModel.unitConstructionList.slotsInUse >= 1)
            {
               GalaxyModel.unitConstructionList.changeUnitInConstructionSignal.add(this.onConstructingUnits);
               GalaxyModel.unitConstructionList.unitProductionFinishedSignal.add(this.onUnitProductionFinished);
               this.setConstructingUnitsProgress(0,0);
            }
            else
            {
               this.textFieldManager.saveAndSetText(this.progressBarInfo.txt_time,Constants_XML_Ids.RINGMENU_TT_INACTIVE);
               this.hideProgressBar();
            }
         }
         else if(_loc3_ == GalaxyWorldObjectCreator.NAME_SPACEPORT)
         {
            GalaxyModel.spacePortData.cooldownRemainingSignal.add(this.onSpaceportCooldownChanged);
         }
      }
      
      private function onSpaceportCooldownChanged(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         var _loc3_:String = param1[1];
         if(param1[2] > 0 && _loc2_ == GalaxyModel.stationData.stationID)
         {
            this.isNeeded = true;
            this.show();
            this.setCooldownProgress(_loc3_,param1[2]);
         }
         else
         {
            this.hide();
            this.isNeeded = false;
         }
      }
      
      private function onUnitProductionFinished() : void
      {
         this.hideProgressBar();
      }
      
      private function onBuildComplete(param1:int) : void
      {
         if(param1 == BuildingState.COMPLETE)
         {
            this.setProgress(Constants_XML_Ids.UNITMENU_COPY_SLOT_INACTIVE,0,0);
            this.hide();
         }
      }
      
      public function show() : void
      {
         if(!this.isNeeded)
         {
            return;
         }
         this.showProgressBar();
         this.progressBarInfo.barMc.visible = false;
      }
      
      public function hide() : void
      {
         this.progressBarInfo.visible = false;
      }
      
      public function destroy() : void
      {
         this.removeListeners();
      }
      
      private function removeListeners() : void
      {
         var _loc1_:BuildComponent = null;
         GalaxyModel.unitConstructionList.changeUnitInConstructionSignal.remove(this.onConstructingUnits);
         GalaxyModel.researchData.changeResearchProgressSignal.remove(this.onResearchProgress);
         GalaxyModel.unitConstructionList.unitProductionFinishedSignal.remove(this.onUnitProductionFinished);
         if(Boolean(this.buildingVO) && Boolean(this.buildingVO.composite))
         {
            _loc1_ = this.buildingVO.getComponent(BuildComponent.TYPE) as BuildComponent;
            _loc1_.buildProgressSignal.remove(this.onBuildProgress);
         }
         GalaxyModel.spacePortData.cooldownRemainingSignal.remove(this.onSpaceportCooldownChanged);
      }
      
      private function onConstructingUnits(param1:Array) : void
      {
         var _loc2_:Number = Number(param1[0]);
         var _loc3_:Number = Number(param1[1]);
         this.setConstructingUnitsProgress(_loc2_,_loc3_);
      }
      
      private function setConstructingUnitsProgress(param1:Number, param2:Number) : void
      {
         this.setProgress(Constants_XML_Ids.RINGMENU_TT_ACTIVE_CONSTRUCTION,param1,param2);
      }
      
      private function onBuildProgress(param1:AComponent) : void
      {
         var _loc2_:BuildComponent = param1 as BuildComponent;
         this.setBuildProgress(_loc2_);
      }
      
      private function setBuildProgress(param1:BuildComponent) : void
      {
         var _loc2_:Number = param1.progressTimeLeftInSeconds;
         var _loc3_:Number = param1.progressInPercent;
         var _loc4_:String = param1.inRepairProgress ? Constants_XML_Ids.RINGMENU_TT_ACTIVE_REPAIR : Constants_XML_Ids.RINGMENU_TT_ACTIVE_BUILD;
         this.setProgress(_loc4_,_loc2_,_loc3_);
      }
      
      private function onResearchProgress() : void
      {
         this.setResearchProgress();
      }
      
      private function setResearchProgress() : void
      {
         var _loc1_:Number = GalaxyModel.researchData.progressTimeLeftInSeconds;
         var _loc2_:Number = GalaxyModel.researchData.progressInPercent;
         this.setProgress(Constants_XML_Ids.RINGMENU_TT_ACTIVE_RESEARCH,_loc1_,_loc2_);
      }
      
      private function setProgress(param1:String, param2:Number, param3:Number) : void
      {
         var _loc4_:String = TimeStringHelper.getShortTimeStringBySeconds(param2,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         this.progressBarInfo.barMc.visible = true;
         this.textFieldManager.saveAndSetText(this.progressBarInfo.txt_time,param1,[_loc4_]);
         this.progressBarInfo.barMc.scaleX = param3;
      }
      
      private function setCooldownProgress(param1:String, param2:Number) : void
      {
         this.progressBarInfo.barMc.visible = true;
         this.textFieldManager.saveAndSetText(this.progressBarInfo.txt_time,Constants_XML_Ids.RINGMENU_TT_ACTIVE_TRANSPORT_COOLDOWN,[param1]);
         this.progressBarInfo.barMc.scaleX = param2;
      }
      
      private function showProgressBar() : void
      {
         this.progressBarInfo.visible = true;
         this.progressBarInfo.barMc.scaleX = 0;
      }
      
      private function hideProgressBar() : void
      {
         this.progressBarInfo.visible = false;
      }
      
      private function get progressBarInfo() : Ringmenu_Building_ProgressInfo
      {
         return this.disp as Ringmenu_Building_ProgressInfo;
      }
      
      private function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

