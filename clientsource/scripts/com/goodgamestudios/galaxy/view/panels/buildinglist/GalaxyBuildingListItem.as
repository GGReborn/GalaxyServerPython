package com.goodgamestudios.galaxy.view.panels.buildinglist
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BuildingState;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.constructionlist.C2SUnlockConstructionSlotVO;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SFastCompleteObjectVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.construction.ConstructionSlotVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.view.components.buildlist.BasicBuildListItem;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyBuySlotDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyBuySlotDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.GalaxyTimeStringHelper;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.galaxy.world.vo.component.BuildComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.goodgamestudios.rendering.clipsource.concreteSources.ExternalTexturePackerClipSource;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyBuildingListItem extends BasicBuildListItem
   {
      
      private var _target:BasicBuilding;
      
      private var btnInstantModel:PremiumButtonModel;
      
      private var btnUnlockModel:PremiumButtonModel;
      
      public function GalaxyBuildingListItem(param1:MovieClip)
      {
         super(param1);
         ITEM_SIZE = 67;
         ITEM_SPACE = 0;
         ITEM_SLOTSIZE = ITEM_SIZE + ITEM_SPACE;
         TARGET_MC_SIZE = ITEM_SIZE * 0.8;
         this.buildingListItemMC.content.mouseChildren = false;
         this.buildingListItemMC.content.mouseEnabled = true;
         this.buildingListItemMC.bg.mouseChildren = false;
         this.buildingListItemMC.icon_Lock.mouseChildren = this.buildingListItemMC.icon_Lock.mouseEnabled = false;
         this.buildingListItemMC.bg.gotoAndStop(1);
         this.buildingListItemMC.addEventListener(MouseEvent.ROLL_OVER,this.onOverBuildItem);
         this.buildingListItemMC.addEventListener(MouseEvent.ROLL_OUT,this.onOutBuildItem);
         this.buildingListItemMC.content.addEventListener(MouseEvent.CLICK,this.onClick);
         this.buildingListItemMC.btn_instant.addEventListener(MouseEvent.CLICK,this.onClickInstant);
      }
      
      public function initPremiumButtons() : void
      {
         this.btnInstantModel = new PremiumButtonModel(this.buildingListItemMC.btn_instant);
         this.btnUnlockModel = new PremiumButtonModel(this.buildingListItemMC.btn_unlock);
         this.btnInstantModel.setCostToButton();
         this.btnUnlockModel.setCostToButton();
      }
      
      override public function setIcons() : void
      {
         this.buildingListItemMC.mouseChildren = true;
         this.buildingListItemMC.toolTipText = null;
         if(this.buildingListItemMC.hasEventListener(MouseEvent.CLICK))
         {
            this.buildingListItemMC.removeEventListener(MouseEvent.CLICK,this.onClickUnlock);
         }
         if(isLocked)
         {
            this.buildingListItemMC.mouseChildren = false;
            this.buildingListItemMC.btn_unlock.visible = this.buildingListItemMC.icon_Lock.visible = true;
            this.buildingListItemMC.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_BUILDSLOT_RENT;
            if(!GalaxyModel.tutorialData.active)
            {
               this.buildingListItemMC.addEventListener(MouseEvent.CLICK,this.onClickUnlock);
               this.buildingListItemMC.btn_unlock.enableButton = true;
            }
            else
            {
               this.buildingListItemMC.btn_unlock.enableButton = false;
            }
         }
         else
         {
            this.buildingListItemMC.btn_unlock.visible = this.buildingListItemMC.icon_Lock.visible = false;
         }
         this.buildingListItemMC.content.visible = !isLocked && !isFree;
         this.buildingListItemMC.content.mc_statusIcon.visible = !isLocked && !isFree;
      }
      
      public function get targetBuilding() : BasicBuilding
      {
         return this._target;
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.targetBuilding)
         {
            this.targetBuilding.hasRingMenu = false;
            switch(this.build.buildingState)
            {
               case BuildingState.BUILDINPROGRESS:
               case BuildingState.BUILDSTOPPED:
               case BuildingState.UPGRADEINPROGRESS:
               case BuildingState.UPGRADESTOPPED:
                  GalaxyLayoutManager.getInstance().isoScreen.isoWorld.showMenuSignal.signal(this.targetBuilding);
                  this.targetBuilding.hasRingMenu = true;
            }
            GalaxyLayoutManager.getInstance().showBuildingInfo.signal(this.targetBuilding.buildingVO);
         }
      }
      
      private function onClickInstant(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if((param1.target as BasicButton).enabled)
         {
            this.buildingListItemMC.btn_instant.enableButton = false;
            _loc2_ = {"OID":this.targetBuilding.objectID};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteObjectVO(_loc2_));
         }
      }
      
      private function onClickUnlock(param1:MouseEvent) : void
      {
         var _loc2_:int = SharedBalancing.CONSTRUCTION_SLOT_RENT_TIME * Constants_Time.SEC2DAYS;
         GalaxyLayoutManager.getInstance().showDialog(GalaxyBuySlotDialog.NAME,new GalaxyBuySlotDialogProperties(GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.CONSTRUCTION_SLOT_RENT_PREMIUM),this.buySlot,Constants_XML_Ids.REQUEST_TITLE_BUILDSLOT,Constants_XML_Ids.REQUEST_COPY_BUILDSLOT,_loc2_.toString()));
      }
      
      private function buySlot(param1:Array = null) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SUnlockConstructionSlotVO());
      }
      
      public function set targetBuilding(param1:BasicBuilding) : void
      {
         if(this.targetBuilding && this.targetBuilding.disp && Boolean(this.build))
         {
            this.build.buildProgressSignal.remove(this.onProgress);
         }
         this._target = param1;
         this.buildingListItemMC.content.mc_statusIcon.visible = false;
         this.buildingListItemMC.btn_instant.enableButton = GalaxyModel.userData.userLevel >= Constants_Tutorial.UPGRADEHQ_FROM_LEVEL;
         if(this.targetBuilding)
         {
            this.onProgress(this.build);
            this.showTarget(this.build);
            this.setBuildStatus();
            this.build.buildProgressSignal.add(this.onProgress);
            this.build.buildStateSignal.add(this.onBuildStateChange);
            this.buildingListItemMC.content.visible = true;
            this.buildingListItemMC.btn_instant.visible = this.build.buildingState != BuildingState.REPAIRINPROGRESS;
         }
         else
         {
            this.buildingListItemMC.icon_Lock.visible = false;
            this.buildingListItemMC.content.visible = false;
            this.buildingListItemMC.btn_instant.visible = false;
         }
      }
      
      private function onBuildStateChange(param1:int) : void
      {
         this.setBuildStatus();
      }
      
      private function onProgress(param1:BuildComponent) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.inStop)
         {
            _loc2_ = param1.stopTimeLeftInSeconds;
            _loc3_ = param1.stopInPercent;
         }
         else
         {
            _loc2_ = param1.progressTimeLeftInSeconds;
            _loc3_ = param1.progressInPercent;
         }
         var _loc4_:Number = SharedBalancing.calcPremiumForTimeInSeconds(param1.progressTimeLeftInSeconds,GalaxyModel.userData.userXP);
         var _loc5_:String = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE_VALUE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + GalaxyModel.costsData.getFinalCostsPremium(_loc4_);
         this.buildingListItemMC.btn_instant.toolTipText = _loc5_;
         if(param1.inRepairProgress)
         {
            textfieldManager.setText(this.buildingListItemMC.content.txt_info,"--:--:--");
            this.buildingListItemMC.content.progressMask.scaleX = 0;
         }
         else
         {
            textfieldManager.setText(this.buildingListItemMC.content.txt_info,TimeStringHelper.getShortTimeStringBySeconds(_loc2_,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
            this.buildingListItemMC.content.progressMask.scaleX = _loc3_;
         }
      }
      
      private function showTarget(param1:BuildComponent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:UpgradeComponent = null;
         switch(param1.buildingState)
         {
            case BuildingState.UPGRADEINPROGRESS:
            case BuildingState.UPGRADESTOPPED:
               _loc3_ = this.targetBuilding.buildingVO.getComponent(UpgradeComponent.TYPE) as UpgradeComponent;
               _loc2_ = _loc3_.upgradeWodID;
               break;
            default:
               _loc2_ = this.targetBuilding.wodId;
         }
         addWodPic(this.buildingListItemMC.content.mc_container,_loc2_);
         this.buildingListItemMC.content.mc_statusIcon.visible = true;
      }
      
      private function setBuildStatus() : void
      {
         switch(this.build.buildingState)
         {
            case BuildingState.BUILDINPROGRESS:
            case BuildingState.UPGRADEINPROGRESS:
               this.buildingListItemMC.content.mc_statusIcon.gotoAndStop(1);
               break;
            case BuildingState.REPAIRINPROGRESS:
            case BuildingState.UPGRADESTOPPED:
            case BuildingState.BUILDSTOPPED:
               this.buildingListItemMC.content.mc_statusIcon.gotoAndStop(2);
         }
      }
      
      override public function remove() : void
      {
         this.buildingListItemMC.removeEventListener(MouseEvent.ROLL_OVER,this.onOverBuildItem);
         this.buildingListItemMC.removeEventListener(MouseEvent.ROLL_OUT,this.onOutBuildItem);
         this.buildingListItemMC.content.removeEventListener(MouseEvent.CLICK,this.onClick);
         this.buildingListItemMC.btn_instant.removeEventListener(MouseEvent.CLICK,this.onClickInstant);
         this.buildingListItemMC.btn_unlock.removeEventListener(MouseEvent.CLICK,this.onClickUnlock);
         if(this.targetBuilding && this.targetBuilding.disp && Boolean(this.build))
         {
            this.build.buildProgressSignal.remove(this.onProgress);
            this.build.buildStateSignal.remove(this.onBuildStateChange);
         }
         this.btnInstantModel.destroy();
         this.btnUnlockModel.destroy();
         super.remove();
      }
      
      private function onOutBuildItem(param1:MouseEvent) : void
      {
         this.buildingListItemMC.bg.gotoAndStop(1);
      }
      
      private function onOverBuildItem(param1:MouseEvent) : void
      {
         if(!_slotVO.isAlwaysUnlocked && !_slotVO.isLocked)
         {
            this.buildingListItemMC.content.toolTipText = this.buildingListItemMC.bg.toolTipText = Constants_XML_Ids.BUILDPROGRESS_TT_BUILDSLOT_RENT_REMAINING + GalaxyToolTipManager.ID_PARAM_SEPERATOR + [GalaxyTimeStringHelper.getToolTipTime(this.constructionSlotVO.remainingTimeInSeconds)].toString();
         }
         this.buildingListItemMC.bg.gotoAndStop(2);
      }
      
      public function get constructionSlotVO() : ConstructionSlotVO
      {
         return slotVO as ConstructionSlotVO;
      }
      
      private function get buildingListItemMC() : BuildListItem
      {
         return disp as BuildListItem;
      }
      
      private function get build() : BuildComponent
      {
         return this.targetBuilding.buildingVO.getComponent(BuildComponent.TYPE) as BuildComponent;
      }
      
      override protected function getClipSourceClass() : Class
      {
         return ExternalTexturePackerClipSource;
      }
      
      override protected function getAssetFileURL(param1:StringComponent) : String
      {
         return param1.texturePackerAssetFileURL;
      }
      
      override protected function getClipClassName(param1:StringComponent) : String
      {
         return param1.getTexturePackerObjectClipClassName;
      }
   }
}

