package com.goodgamestudios.galaxy.view.dialogs.tutorial
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.tutorial.properties.GalaxyTutorialFinisherDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyTutorialFinisherDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyTutorialFinisherDialog";
      
      public function GalaxyTutorialFinisherDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         this.finisherDialog.animation.content.btn_ok.toolTipText = Constants_XML_Ids.TUTORIALEND_TT_BONUS_CONFIRM;
         this.finisherDialog.animation.content.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textFieldManager.saveAndSetText(this.finisherDialog.animation.title.txt_title,Constants_XML_Ids.TUTORIALEND_TITLE_TUTORIALEND);
         textFieldManager.saveAndSetText(this.finisherDialog.animation.content.txt_title,Constants_XML_Ids.TUTORIALEND_COPY_TUTORIALEND_REWARD);
         textFieldManager.saveAndSetText(this.finisherDialog.animation.content.txt_copy,Constants_XML_Ids.TUTORIALEND_COPY_TUTORIALEND);
         this.finisherDialog.animation.content.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         textFieldManager.setText(this.finisherDialog.animation.content.txt_titan,this.finisherProperties.titan.toString());
         this.finisherDialog.animation.content.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         textFieldManager.setText(this.finisherDialog.animation.content.txt_silicon,this.finisherProperties.silicon.toString());
         this.finisherDialog.animation.content.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         textFieldManager.setText(this.finisherDialog.animation.content.txt_energy,this.finisherProperties.energy.toString());
         this.finisherDialog.animation.content.npcLayer.stop();
         this.finisherDialog.animation.content.npcHolder.alpha = 1;
         WodPicHelper.addWodPicWithClassName("Npc_3",this.finisherDialog.animation.content.npcHolder);
         this.finisherDialog.animation.content.npcLayer.gotoAndPlay(1);
         this.finisherDialog.animation.content.npcHolder.alpha = 1;
      }
      
      override public function show() : void
      {
         super.show();
         this.finisherDialog.animation.gotoAndPlay(1);
         textFieldManager.saveAndSetText(this.finisherDialog.animation.content.btn_ok.textField,Constants_XML_Ids.TUTORIALEND_BTN_BONUS_CONFIRM);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            setDialogPosition(600,325);
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.finisherDialog.animation.content.btn_ok:
            case this.finisherDialog.animation.content.btn_close:
               hide();
         }
      }
      
      private function get finisherProperties() : GalaxyTutorialFinisherDialogProperties
      {
         return properties as GalaxyTutorialFinisherDialogProperties;
      }
      
      public function get finisherDialog() : GalaxyTutorialFinisher
      {
         return disp as GalaxyTutorialFinisher;
      }
   }
}

