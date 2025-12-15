package com.goodgamestudios.galaxy.view.tutorial
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.tutorial.properties.GalaxyTutorialStepStartPanelProperties;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyTutorialStepStartPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyTutorialStepStartPanel";
      
      private const STANDARD_TEXTFIELD_HEIGHT:Number = 82.15;
      
      private const DIF_BOTTOM_TEXTFIELD:Number = 8;
      
      private const TEXTFIELD_BTN_PADDING:Number = 15;
      
      private const HEIGHT_CORRECTION:Number = 1;
      
      public function GalaxyTutorialStepStartPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_TUTORIAL_STEP_START;
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.panel.btnLayer.btn_accept.textField,GenericTextIds.BUTTON_CONTINUE);
         this.panel.charLayer.npc_holder.clear();
         this.panel.btnLayer.btn_accept.toolTipText = GenericTextIds.BUTTON_CONTINUE;
         GalaxyModel.tutorialData.currentStep.setQuestPreviewCharacter(this.panel.charLayer.npc_holder,true);
         this.updatePosition();
         textFieldManager.saveAndSetText(this.panel.spechBubblelayer.txt_copy,this.stepStartProperties.copy);
         this.panel.spechBubblelayer.txt_copy.autoSize = TextFieldAutoSize.LEFT;
         if(this.stepStartProperties.title)
         {
            this.panel.spechBubblelayer.txt_title.visible = true;
            textFieldManager.saveAndSetText(this.panel.spechBubblelayer.txt_title,this.stepStartProperties.title);
            this.panel.spechBubblelayer.txt_title.autoSize = TextFieldAutoSize.LEFT;
            this.panel.spechBubblelayer.txt_copy.y = this.panel.spechBubblelayer.txt_title.y + this.panel.spechBubblelayer.txt_title.height;
         }
         else
         {
            this.panel.spechBubblelayer.txt_title.visible = false;
            this.panel.spechBubblelayer.txt_copy.y = this.panel.spechBubblelayer.txt_title.y;
         }
         var _loc1_:Number = this.panel.spechBubblelayer.txt_copy.height;
         this.panel.spechBubblelayer.txt_copy.autoSize = TextFieldAutoSize.NONE;
         this.panel.spechBubblelayer.txt_copy.height = _loc1_ + 2;
         this.scaleSpeechBubble();
         layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.panel.btnLayer.btn_accept,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.Use,-20);
      }
      
      private function scaleSpeechBubble() : void
      {
         this.panel.spechBubblelayer.bg.scaleY = 1;
         var _loc1_:Number = this.panel.spechBubblelayer.txt_copy.height;
         if(this.panel.spechBubblelayer.txt_title.visible)
         {
            _loc1_ += this.panel.spechBubblelayer.txt_title.height;
         }
         var _loc2_:Number = Math.max(_loc1_,this.STANDARD_TEXTFIELD_HEIGHT) + this.panel.btnLayer.height;
         this.panel.spechBubblelayer.bg.height = this.panel.spechBubblelayer.bg.height + (_loc2_ - this.STANDARD_TEXTFIELD_HEIGHT) - this.DIF_BOTTOM_TEXTFIELD + this.HEIGHT_CORRECTION + this.TEXTFIELD_BTN_PADDING;
         var _loc3_:Number = this.panel.spechBubblelayer.y + this.panel.spechBubblelayer.bg.height - this.panel.btnLayer.height - this.HEIGHT_CORRECTION;
         this.panel.btnLayer.y = _loc3_;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.panel.btnLayer.btn_accept:
               hide();
               layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
               if(this.stepStartProperties.closeFunction != null)
               {
                  this.stepStartProperties.closeFunction();
               }
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight * 0.5;
            disp.x = disp.stage.stageWidth * 0.5;
         }
      }
      
      protected function get stepStartProperties() : GalaxyTutorialStepStartPanelProperties
      {
         return properties as GalaxyTutorialStepStartPanelProperties;
      }
      
      public function get panel() : GalaxyTutorialGuide
      {
         return disp as GalaxyTutorialGuide;
      }
   }
}

