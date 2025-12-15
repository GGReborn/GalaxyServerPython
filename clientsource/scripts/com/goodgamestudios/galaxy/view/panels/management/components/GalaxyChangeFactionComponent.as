package com.goodgamestudios.galaxy.view.panels.management.components
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.management.GalaxyChangeFactionDialog;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyChangeFactionComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyChangeFactionComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function show() : void
      {
         textfieldManager.saveAndSetText(this.component.txt_actions_commander,Constants_XML_Ids.MANAGEMENTMENU_COPY_MANAGEMENT_USER);
         textfieldManager.saveAndSetText(this.component.btn_change_faction.textField,Constants_XML_Ids.MANAGEMENTMENU_BTN_FACTION_CHANGE);
         this.component.btn_change_faction.toolTipText = Constants_XML_Ids.MANAGEMENTMENU_TT_FACTION_CHANGE;
         this.setFactionInfo();
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         GalaxyModel.userData.setFactionSignal.add(this.onFactionChanged);
         super.addEventsOnShow();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.userData.setFactionSignal.remove(this.onFactionChanged);
         super.removeEventsOnHide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.component.btn_change_faction:
               this.onChangeFaction();
         }
      }
      
      private function onChangeFaction() : void
      {
         layoutManager.showDialog(GalaxyChangeFactionDialog.NAME,null);
      }
      
      private function onFactionChanged(param1:int) : void
      {
         this.setFactionInfo();
      }
      
      private function setFactionInfo() : void
      {
         var _loc1_:int = 0;
         _loc1_ = GalaxyModel.ownerData.getOwnInfoVO().factionId;
         textfieldManager.saveAndSetText(this.component.txt_faction,_loc1_ + Constants_XML_Ids.NAMES_FACTION);
         var _loc2_:Class = getDefinitionByName("FactionIcon_" + _loc1_) as Class;
         GoodgameMovieClip(this.component.factionHolder).replaceIcon(_loc2_);
         GoodgameMovieClip(this.component.factionHolder).scaleX = GoodgameMovieClip(this.component.factionHolder).scaleY = 0.7;
         this.component.factionHolder.mouseChildren = false;
         this.component.factionHolder.toolTipText = _loc1_ + Constants_XML_Ids.NAMES_FACTION;
      }
      
      public function get component() : ChangeFactionComponent
      {
         return disp as ChangeFactionComponent;
      }
   }
}

