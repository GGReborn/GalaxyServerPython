package com.goodgamestudios.galaxy.view.panels.outerspace.components
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.panels.outerspace.stationlist.GalaxyOuterSpaceStationListRandomItem;
   import flash.display.DisplayObject;
   
   public class GalaxyRandomListComponent extends GalaxyOuterSpaceAbstractListComponent
   {
      
      public function GalaxyRandomListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         scrollList.scrollItemClass = GalaxyOuterSpaceStationListRandomItem;
         scrollList.scrollStep = 10;
         this.component.icon_alliance_rank.toolTipText = Constants_XML_Ids.TERMS_USER_ALLIANCE_STATUS;
         this.component.icon_faction.toolTipText = Constants_XML_Ids.TERMS_FACTION;
         this.component.icon_level.toolTipText = Constants_XML_Ids.TERMS_LEVEL;
         this.component.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.component.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         textfieldManager.saveAndSetText(this.component.txt_title_alliancename,Constants_XML_Ids.SECTORMAP_COPY_ALLIANCE_NAME);
         textfieldManager.saveAndSetText(this.component.txt_title_playername,GenericTextIds.COMMON_NAME);
      }
      
      public function get component() : OuterSpaceListRandomComponent
      {
         return disp as OuterSpaceListRandomComponent;
      }
   }
}

