package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance.sublayers
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorMedalCountComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyAllianceExternalOverviewComponent extends GalaxyFlashUIComponent
   {
      
      private var medalComponent:GalaxyHonorMedalCountComponent;
      
      public function GalaxyAllianceExternalOverviewComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.medalComponent = new GalaxyHonorMedalCountComponent(this.component);
         textfieldManager.saveAndSetText(this.component.txt_title_alliance_name,Constants_XML_Ids.ALLIANCEINFO_COPY_ALLIANCEINFO_DESCRIPTION);
         textfieldManager.saveAndSetText(this.component.txt_title_alliance_description,Constants_XML_Ids.ALLIANCEMENU_COPY_ALLIANCE_DESCRIPTION);
         this.component.icon_rank.toolTipText = Constants_XML_Ids.TERMS_ALLIANCE_RANK;
         this.component.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.component.icon_membercount.toolTipText = Constants_XML_Ids.TERMS_MEMBERCOUNT;
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.add(this.onExternalInfoLoaded);
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
         GalaxyModel.externalAllianceData.externalInfoLoadedSignal.remove(this.onExternalInfoLoaded);
      }
      
      private function onExternalInfoLoaded() : void
      {
         textfieldManager.setText(this.component.txt_copy_alliance_name,GalaxyModel.externalAllianceData.allianceName,false);
         textfieldManager.setText(this.component.txt_copy_alliance_leader,GalaxyModel.externalAllianceData.leaderName);
         textfieldManager.setText(this.component.txt_copy_membercount,String(GalaxyModel.externalAllianceData.memberCount));
         textfieldManager.setText(this.component.txt_copy_alliance_description,GalaxyModel.externalAllianceData.allianceDescription);
         textfieldManager.setText(this.component.txt_copy_alliance_grade,String(GalaxyModel.externalAllianceData.allianceRank));
         textfieldManager.setText(this.component.txt_copy_honor,String(GalaxyModel.externalAllianceData.currentHonor));
         this.medalComponent.setMedalCount(GalaxyModel.externalAllianceData.medalCountVO);
      }
      
      public function get component() : AllianceExternalOverviewComponent
      {
         return disp as AllianceExternalOverviewComponent;
      }
   }
}

