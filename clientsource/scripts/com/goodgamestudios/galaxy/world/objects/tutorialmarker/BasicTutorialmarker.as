package com.goodgamestudios.galaxy.world.objects.tutorialmarker
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.galaxy.world.vo.tutorialmarker.BasicTutorialmarkerVO;
   import com.goodgamestudios.isocore.helper.IsoGraphicHelper;
   import flash.display.Sprite;
   
   public class BasicTutorialmarker extends GalaxyInteractiveFloorObject
   {
      
      public function BasicTutorialmarker()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         if(!disp)
         {
            disp = new Sprite();
         }
         objectLayer = new Sprite();
         disp.addChild(objectLayer);
         var _loc1_:Sprite = IsoGraphicHelper.getIsoRectangle(this.markerVO.width,this.markerVO.height,world.map.grid.tileW,65280,0.2);
         objectLayer.addChild(_loc1_);
      }
      
      override public function set visualX(param1:Number) : void
      {
         super.visualX = param1;
      }
      
      override public function set visualY(param1:Number) : void
      {
         super.visualY = param1 - Constants_Basic.ISOTILESIZE_Y / 2;
      }
      
      private function get markerVO() : BasicTutorialmarkerVO
      {
         return vo as BasicTutorialmarkerVO;
      }
      
      override public function show() : void
      {
         disp.visible = true;
         if(GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_BUILD_ENERGY_BUILDING)
         {
            GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.spotOnElement(objectLayer,1.8,0,-10);
         }
         GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.addTutorialArrow(objectLayer,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-disp.width / 2.5,disp.height);
         GalaxyLayoutManager.getInstance().tutorialLayoutElementsManager.updatePosition();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
   }
}

