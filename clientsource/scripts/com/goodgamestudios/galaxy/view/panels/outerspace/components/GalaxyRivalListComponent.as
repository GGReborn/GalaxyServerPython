package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.panels.outerspace.stationlist.GalaxyOuterSpaceStationListRivalsItem;
   import flash.display.DisplayObject;
   
   public class GalaxyRivalListComponent extends GalaxyOuterSpaceAbstractListComponent
   {
      
      public function GalaxyRivalListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         scrollList.scrollItemClass = GalaxyOuterSpaceStationListRivalsItem;
         scrollList.scrollStep = 10;
         this.component.icon_alliance_rank.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         this.component.icon_faction.toolTipText = Constants_XML_Ids.TERMS_FACTION;
         this.component.icon_level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.component.icon_attacksDefended.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_RIVALS_DEFEATS;
         this.component.icon_attacksDone.toolTipText = Constants_XML_Ids.SECTORMAP_TT_LIST_RIVALS_ATTACKS;
         this.component.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.component.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         textfieldManager.saveAndSetText(this.component.txt_title_alliancename,Constants_XML_Ids.SECTORMAP_COPY_ALLIANCE_NAME);
         textfieldManager.saveAndSetText(this.component.txt_title_playername,GenericTextIds.COMMON_NAME);
      }
      
      public function get component() : OuterSpaceListRivalsComponent
      {
         return disp as OuterSpaceListRivalsComponent;
      }
   }
}

