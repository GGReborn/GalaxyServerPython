package com.goodgamestudios.galaxy.outerspace.objects.outerspaceobject
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ingameevents.interfaces.ISectorMapIngameEventProxy;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.vo.BasicOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.sectorobject.PvEOuterSpaceobjectVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class PvEOuterSpaceObject extends InteractiveOuterSpaceObject
   {
      
      private var stationAsset:MovieClip;
      
      public function PvEOuterSpaceObject()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         var _loc1_:ISectorMapIngameEventProxy = null;
         if(!disp)
         {
            disp = new Sprite();
            (interactiveOuterSpaceObjectVO as BasicOuterSpaceObjectVO).updateValuesFromServerSignal.add(this.onVOChange);
            (interactiveOuterSpaceObjectVO as InteractiveOuterSpaceObjectVO).visibilitySignal.add(onChangeVisibility);
         }
         onChangeVisibility((interactiveOuterSpaceObjectVO as BasicOuterSpaceObjectVO).isVisibleOnMap);
         if(!objectLayer)
         {
            objectLayer = new Sprite();
            disp.addChild(objectLayer);
            if(GalaxyModel.ingameEventData.activ)
            {
               _loc1_ = GalaxyModel.ingameEventData.getEventProxyByBaseID(this.pveVO.objectID);
               if(_loc1_)
               {
                  this.createEventPVEAsset();
                  addMouseListener();
                  return;
               }
            }
            this.createNormalPVEAsset();
         }
         addMouseListener();
      }
      
      private function createEventPVEAsset() : void
      {
         this.stationAsset = new EventPveOuterSpaceAsset();
         this.stationAsset.mouseChildren = false;
         objectLayer.addChild(this.stationAsset);
         textfieldManager.setText(this.stationAsset.txt_name,this.pveVO.stationNameString);
         var _loc1_:ISectorMapIngameEventProxy = GalaxyModel.ingameEventData.getEventProxyByBaseID(this.pveVO.objectID);
         textfieldManager.setText(this.stationAsset.txt_level,_loc1_.level.toString());
      }
      
      private function createNormalPVEAsset() : void
      {
         this.stationAsset = new PveOuterSpaceAsset();
         this.stationAsset.mouseChildren = false;
         objectLayer.addChild(this.stationAsset);
         textfieldManager.saveAndSetText(this.stationAsset.txt_name,Constants_XML_Ids.NAMES_PVE_BASE);
         textfieldManager.setText(this.stationAsset.txt_level,this.pveVO.ownerLevel.toString());
         var _loc1_:ColorMatrix = new ColorMatrix();
         _loc1_.colorize(Constants_Outerspace.COLOR_PVE,1);
         this.stationAsset.deco.filters = [_loc1_.filter];
         this.stationAsset.icon_faction.gotoAndStop(1);
         this.stationAsset.icon_faction.scaleX = this.stationAsset.icon_faction.scaleY = 0.8;
      }
      
      override public function set visualX(param1:Number) : void
      {
         disp.x = param1 + 80;
      }
      
      override public function addDispToLayer(param1:Sprite) : void
      {
         super.addDispToLayer(param1);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.addTutorialArrow(this.stationAsset,TutorialArrowMirrowEnum.DontUse,TutorialArrowFlipEnum.Use,0,10);
            GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.spotOnElement(this.stationAsset,1.4,-20);
         }
      }
      
      override protected function onVOChange(param1:VisualVO) : void
      {
         this.initVisualRep();
      }
      
      override public function remove() : void
      {
         (interactiveOuterSpaceObjectVO as BasicOuterSpaceObjectVO).updateValuesFromServerSignal.remove(this.onVOChange);
         super.remove();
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
      
      override public function onRollOut(param1:MouseEvent) : void
      {
         outerSpaceMap.showInfoToolTipSignal.signal([false]);
         super.onRollOut(param1);
      }
      
      private function get pveVO() : PvEOuterSpaceobjectVO
      {
         return interactiveOuterSpaceObjectVO as PvEOuterSpaceobjectVO;
      }
   }
}

