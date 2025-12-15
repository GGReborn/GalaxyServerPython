package com.goodgamestudios.galaxy.view.panels.outerspace.stationlist
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.PVEStationNameGenerator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.outerspace.OuterSpaceStationListScrollItemVO;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyOuterSpaceStationListPveItem extends GalaxyScrollItem
   {
      
      private const OPEN_X:int = 43;
      
      public function GalaxyOuterSpaceStationListPveItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:OuterSpaceStationListScrollItemVO = scrollItemVO as OuterSpaceStationListScrollItemVO;
         textfieldManager.setText(this.item.txt_copy_playername,PVEStationNameGenerator.instance().getName(_loc1_.sectorStationListVO.id,_loc1_.sectorStationListVO.playerLevel));
         textfieldManager.saveAndSetText(this.item.txt_copy_alliance,Constants_XML_Ids.NAMES_PVE_BASE);
         this.item.icon_faction.gotoAndStop(_loc1_.sectorStationListVO.faction);
         textfieldManager.setText(this.item.txt_copy_level,_loc1_.sectorStationListVO.playerLevel.toString());
         this.item.icon_faction.mouseChildren = false;
         this.item.icon_faction.toolTipText = _loc1_.sectorStationListVO.faction + Constants_XML_Ids.NAMES_FACTION;
         this.item.btn_layer.btn_spy.toolTipText = Constants_XML_Ids.TERMS_SPY;
         this.item.btn_layer.x = 0;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.btn_layer.btn_spy:
               this.onVisit();
               break;
            default:
               super.onMouseClick(param1);
         }
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         this.foldIn();
         super.onRollOut(param1);
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         this.foldOut();
         super.onRollOver(param1);
      }
      
      private function onVisit() : void
      {
         var _loc1_:int = (scrollItemVO as OuterSpaceStationListScrollItemVO).sectorStationListVO.id;
         GalaxyModel.outerSpaceSectorData.joinStationAndSaveCurrentPosition(_loc1_);
      }
      
      private function foldIn() : void
      {
         GTweener.removeTweens(this.item.btn_layer);
         GTweener.to(this.item.btn_layer,0.2,{"x":0});
      }
      
      private function foldOut() : void
      {
         GTweener.removeTweens(this.item.btn_layer);
         GTweener.to(this.item.btn_layer,0.2,{"x":this.OPEN_X});
      }
      
      override protected function onActiveStateChange() : void
      {
      }
      
      public function get item() : OuterSpaceListItemPVE
      {
         return _disp as OuterSpaceListItemPVE;
      }
   }
}

