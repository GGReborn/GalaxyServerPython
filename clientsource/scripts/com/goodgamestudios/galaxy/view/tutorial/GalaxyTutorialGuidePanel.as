package com.goodgamestudios.galaxy.view.tutorial
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.tutorial.substeps.SubStepVO;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyTutorialGuidePanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyTutorialGuidePanel";
      
      private const STANDARD_TEXTFIELD_HEIGHT:Number = 82.15;
      
      public function GalaxyTutorialGuidePanel(param1:DisplayObject)
      {
         super(param1);
      }
      
      public static function onCloseStart() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onCloseStart);
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.updateText();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.tutorialData.currentStep.changeCurrentSubStepSignal.add(this.onChangeSubStep);
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.tutorialData.currentStep.changeCurrentSubStepSignal.remove(this.onChangeSubStep);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.guidePanel.btnLayer.btn_accept:
               layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
               onCloseStart();
         }
      }
      
      private function onChangeSubStep(param1:int) : void
      {
         this.updateText();
      }
      
      private function updateText() : void
      {
         var _loc1_:SubStepVO = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = GalaxyModel.tutorialData.currentStep.currentActivSubStepVO;
         if(_loc1_.visible)
         {
            if(_loc1_.done)
            {
               _loc1_ = GalaxyModel.tutorialData.currentStep.lastDoneVisibleSubstep();
            }
            textFieldManager.saveAndSetText(this.guidePanel.spechBubblelayer.txt_copy,GalaxyModel.tutorialData.currentStepId + "_" + int(_loc1_.visibleId) + Constants_XML_Ids.TUTORIAL_HELPLIST,_loc1_.textParams);
            this.guidePanel.spechBubblelayer.txt_copy.autoSize = TextFieldAutoSize.LEFT;
            _loc2_ = this.guidePanel.spechBubblelayer.txt_copy.height;
            _loc3_ = this.guidePanel.spechBubblelayer.txt_copy.height;
            GalaxyModel.tutorialData.currentStep.setQuestPreviewCharacter(this.guidePanel.charLayer.npc_holder,true);
            this.guidePanel.btnLayer.visible = false;
            this.scaleSpeechBubbleByTextField(this.STANDARD_TEXTFIELD_HEIGHT,_loc2_);
            this.guidePanel.spechBubblelayer.txt_copy.autoSize = TextFieldAutoSize.NONE;
            this.guidePanel.spechBubblelayer.txt_copy.height = _loc3_ + 2;
         }
      }
      
      private function scaleSpeechBubbleByTextField(param1:Number, param2:Number) : void
      {
         this.guidePanel.spechBubblelayer.bg.scaleY = 1;
         if(param2 > this.STANDARD_TEXTFIELD_HEIGHT)
         {
            this.guidePanel.spechBubblelayer.bg.height += param2 - param1;
         }
      }
      
      override public function updatePosition() : void
      {
         super.updatePosition();
         if(disp && disp.visible && Boolean(disp.stage))
         {
            disp.x = 0 + disp.width * 0.5 + 25;
            disp.y = GalaxyModel.tutorialData.currentStep.substepPanelPosYOffset;
         }
      }
      
      public function get guidePanel() : GalaxyTutorialGuide
      {
         return disp as GalaxyTutorialGuide;
      }
   }
}

