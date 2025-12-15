package com.goodgamestudios.galaxy.view.dialogs.levelup
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowFlipEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowMirrowEnum;
   import com.goodgamestudios.galaxy.constants.enums.bools.TutorialArrowUseBoundsEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.levelup.properties.GalaxyLevelUpDialogProperties;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyLevelUpDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyLevelUpDialog";
      
      public function GalaxyLevelUpDialog(param1:Sprite)
      {
         super(param1);
      }
      
      public static function onTutorialHide() : void
      {
         GalaxyModel.tutorialData.currentStep.processUserInteraction(onTutorialHide);
      }
      
      override public function show() : void
      {
         super.show();
         this.dialog.animation.gotoAndStop(1);
         this.fillDialog();
         this.dialog.animation.play();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(GalaxyModel.tutorialData.active)
         {
            if(layoutManager.tutorialLayoutElementsManager.isTutorialArrowOnThisItem(this.dialog.animation.content.btn_ok))
            {
               layoutManager.tutorialLayoutElementsManager.removeTutorialArrow();
            }
            onTutorialHide();
         }
      }
      
      private function fillDialog() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            if(GalaxyModel.tutorialData.currentStepId <= Constants_Tutorial.STEP_BUILD_SHIPYARD_PRODUCTION_BUILDING || GalaxyModel.tutorialData.currentStepId == Constants_Tutorial.STEP_SELECT_NAME_STATIONNAME_AND_FACTION || GalaxyModel.tutorialData.currentStepId == Constants_Tutorial.STEP_USE_RESSOURCE_PACKAGE)
            {
               layoutManager.tutorialLayoutElementsManager.addTutorialArrow(this.dialog.animation.content.btn_ok,TutorialArrowMirrowEnum.Use,TutorialArrowFlipEnum.DontUse,-10,-10,TutorialArrowUseBoundsEnum.DontUse);
            }
            layoutManager.tutorialLayoutElementsManager.removeHighlight();
         }
         this.dialog.animation.content.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.animation.content.btn_ok.toolTipText = GenericTextIds.BUTTON_OKAY;
         textFieldManager.saveAndSetText(this.dialog.animation.content.btn_ok.textField,GenericTextIds.BUTTON_OKAY);
         this.dialog.animation.content.icon_portalwarp.toolTipText = Constants_XML_Ids.LEVELUP_COPY_PORTALWARPS_CHARGED;
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_portalrefresh,Constants_XML_Ids.LEVELUP_COPY_PORTALWARPS_CHARGED);
         textFieldManager.saveAndSetText(this.dialog.animation.headline.txt_title,Constants_XML_Ids.LEVELUP_TITLE_LEVELUP);
         textFieldManager.setText(this.dialog.animation.level.txt_level,this.levelUpProperties.newLevel.toString(),false);
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_reward,Constants_XML_Ids.TERMS_REWARD);
         this.dialog.animation.content.icon_titan.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_TITAN;
         textFieldManager.setText(this.dialog.animation.content.txt_titan,this.levelUpProperties.rewardTitan.toString());
         this.dialog.animation.content.icon_silicon.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_SILICON;
         textFieldManager.setText(this.dialog.animation.content.txt_silicon,this.levelUpProperties.rewardSilicon.toString());
         this.dialog.animation.content.icon_energy.toolTipText = Constants_XML_Ids.TERMS_RESOURCE_ENERGY;
         textFieldManager.setText(this.dialog.animation.content.txt_energy,this.levelUpProperties.rewardEnergy.toString());
         this.dialog.animation.content.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         textFieldManager.setText(this.dialog.animation.content.txt_premium,this.levelUpProperties.rewardPremium.toString());
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_congratulation,Constants_XML_Ids.LEVELUP_COPY_LEVELUP,[this.levelUpProperties.newLevel]);
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_improvement_title,Constants_XML_Ids.LEVELUP_COPY_LEVELBONUS);
         this.dialog.animation.content.icon_hp.toolTipText = Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_HITPOINTS;
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_value_hitpoints,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[this.levelUpProperties.incrementHitPoints]);
         this.dialog.animation.content.icon_battle.toolTipText = Constants_XML_Ids.TERMS_TT_TOTAL_LEVELBONUS_DAMAGE;
         textFieldManager.saveAndSetText(this.dialog.animation.content.txt_value_damage,Constants_XML_Ids.VALUES_ADD_PERCENT_VALUE,[this.levelUpProperties.incrementDamage]);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.animation.content.btn_close:
            case this.dialog.animation.content.btn_ok:
               this.hide();
         }
      }
      
      private function get levelUpProperties() : GalaxyLevelUpDialogProperties
      {
         return properties as GalaxyLevelUpDialogProperties;
      }
      
      private function get dialog() : LevelUpDialog
      {
         return disp as LevelUpDialog;
      }
   }
}

