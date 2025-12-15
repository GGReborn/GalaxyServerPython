package com.goodgamestudios.galaxy.outerspace.objects.outerspaceobject
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.StationOuterSpaceObjectVO;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   
   public class StationOuterSpaceObject extends InteractiveOuterSpaceObject
   {
      
      public var nameMC:MovieClip;
      
      private var stationAsset:StationOuterSpaceAsset;
      
      public function StationOuterSpaceObject()
      {
         super();
         hasRingMenu = false;
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
            basicObjectVO.updateValuesFromServerSignal.add(this.onVOChange);
         }
         if(!objectLayer)
         {
            objectLayer = new Sprite();
            disp.addChild(objectLayer);
            this.stationAsset = new StationOuterSpaceAsset();
            this.stationAsset.mouseChildren = false;
            objectLayer.addChild(this.stationAsset);
            addMouseListener();
         }
         this.stationAsset.icon_faction.gotoAndStop(this.stationOuterSpaceObjectVO.ownerInfo.factionId);
         this.stationAsset.icon_faction.scaleX = this.stationAsset.icon_faction.scaleY = 0.8;
         if(this.stationOuterSpaceObjectVO.isOwnMapobject)
         {
            if(GalaxyModel.tutorialData.active)
            {
               GalaxyModel.tutorialData.tutorialFinishedSignal.addOnce(this.onTutorialFinished);
            }
            if(this.stationOuterSpaceObjectVO.stationNameString == "")
            {
               textfieldManager.saveAndSetText(this.stationAsset.txt_name,"");
               textfieldManager.saveAndSetText(this.stationAsset.txt_stationName,Constants_XML_Ids.TUTORIAL_COPY_BASENAME_DEFAULT);
               this.stationAsset.icon_faction.visible = false;
            }
            else
            {
               textfieldManager.setText(this.stationAsset.txt_name,GalaxyModel.userData.userName,false);
               textfieldManager.setText(this.stationAsset.txt_stationName,GalaxyModel.userData.stationList.getStationVOByID(this.stationOuterSpaceObjectVO.objectID).stationNameString,false);
               this.stationAsset.icon_faction.gotoAndStop(GalaxyModel.ownerData.getOwnInfoVO().factionId);
               this.stationAsset.icon_faction.visible = true;
            }
         }
         else
         {
            textfieldManager.setText(this.stationAsset.txt_name,this.stationOuterSpaceObjectVO.ownerInfo.playerName,false);
            textfieldManager.setText(this.stationAsset.txt_stationName,this.stationOuterSpaceObjectVO.stationNameString,false);
            this.stationAsset.icon_faction.visible = true;
         }
         textfieldManager.setText(this.stationAsset.txt_level,this.stationOuterSpaceObjectVO.ownerInfo.playerLevel.toString());
         this.stationAsset.shield.visible = this.stationOuterSpaceObjectVO.isShieldProtected;
         var _loc1_:uint = Constants_Outerspace.COLOR_NEUTRAL;
         if(this.stationOuterSpaceObjectVO.ownerInfo.isInAlliance)
         {
            this.stationAsset.alliance_info.rank.visible = true;
            this.stationAsset.alliance_info.rank.gotoAndStop(this.stationOuterSpaceObjectVO.ownerInfo.allianceRank);
            if(GalaxyModel.ownAllianceData.isInSameAlliance(this.stationOuterSpaceObjectVO.ownerInfo.playerID))
            {
               _loc1_ = Constants_Outerspace.COLOR_ALLIANCEMEMBER;
            }
         }
         else
         {
            this.stationAsset.alliance_info.rank.visible = false;
         }
         if(this.stationOuterSpaceObjectVO.ownerInfo.playerID == GalaxyModel.userData.playerID)
         {
            _loc1_ = Constants_Outerspace.COLOR_USER;
            this.stationAsset.own.visible = true;
         }
         else
         {
            this.stationAsset.own.visible = false;
         }
         var _loc2_:ColorMatrix = new ColorMatrix();
         _loc2_.colorize(_loc1_,1);
         this.colorizeElements(_loc2_.filter);
         this.stationAsset.txt_name.textColor = _loc1_;
      }
      
      override public function set visualX(param1:Number) : void
      {
         disp.x = param1 + 80;
      }
      
      private function onTutorialFinished() : void
      {
         disp.visible = false;
      }
      
      private function colorizeElements(param1:ColorMatrixFilter) : void
      {
         this.stationAsset.deco.filters = [param1];
         this.stationAsset.alliance_info.rank.filter = [param1];
      }
      
      override protected function onVOChange(param1:VisualVO) : void
      {
         this.initVisualRep();
      }
      
      override public function remove() : void
      {
         basicObjectVO.updateValuesFromServerSignal.remove(this.onVOChange);
         super.remove();
      }
      
      override public function showRingMenu() : void
      {
         if(!GalaxyModel.tutorialData.active && this.stationOuterSpaceObjectVO.ownerInfo && !this.stationOuterSpaceObjectVO.ownerInfo.isRuin)
         {
            outerSpaceMap.showRingMenuSignal.signal([this,BaseType.PVP]);
         }
      }
      
      override public function onRollOver(param1:MouseEvent) : void
      {
         if(outerSpaceMap.mouse.isWorldDragging)
         {
            return;
         }
         if(!hasRingMenu)
         {
            outerSpaceMap.showInfoToolTipSignal.signal([true,this]);
         }
         super.onRollOver(param1);
      }
      
      override public function onMouseUp(param1:MouseEvent) : void
      {
         super.onMouseUp(param1);
         showOwnerLines();
      }
      
      override public function onRollOut(param1:MouseEvent) : void
      {
         outerSpaceMap.showInfoToolTipSignal.signal([false]);
         super.onRollOut(param1);
      }
      
      public function get stationOuterSpaceObjectVO() : StationOuterSpaceObjectVO
      {
         return vo as StationOuterSpaceObjectVO;
      }
   }
}

