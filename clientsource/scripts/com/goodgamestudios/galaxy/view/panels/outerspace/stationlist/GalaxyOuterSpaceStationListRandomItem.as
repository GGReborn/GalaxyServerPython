package com.goodgamestudios.galaxy.view.panels.outerspace.stationlist
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.outerspace.OuterSpaceStationListScrollItemVO;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.GalaxySpacePortInstantCooldownDialog;
   import com.goodgamestudios.galaxy.view.dialogs.spaceport.properties.GalaxySpacePortInstantDialogProperties;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanel;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanelProperties;
   import com.gskinner.motion.GTweener;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyOuterSpaceStationListRandomItem extends GalaxyScrollItem
   {
      
      private const OPEN_X:int = 100;
      
      private const CLOSE_X:int = -40;
      
      public function GalaxyOuterSpaceStationListRandomItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:OuterSpaceStationListScrollItemVO = scrollItemVO as OuterSpaceStationListScrollItemVO;
         textfieldManager.setText(this.item.txt_copy_playername,_loc1_.sectorStationListVO.playerName);
         this.item.icon_faction.mouseChildren = false;
         this.item.icon_faction.gotoAndStop(_loc1_.sectorStationListVO.faction);
         this.item.icon_faction.toolTipText = _loc1_.sectorStationListVO.faction + Constants_XML_Ids.NAMES_FACTION;
         textfieldManager.setText(this.item.txt_copy_level,_loc1_.sectorStationListVO.playerLevel.toString());
         if(_loc1_.sectorStationListVO.allianceID == Constants_Alliance.NOT_IN_ALLIANCE)
         {
            this.item.icon_alliance_rank.visible = false;
            textfieldManager.setText(this.item.txt_copy_alliance,"[ --- ]");
         }
         else
         {
            this.item.icon_alliance_rank.visible = true;
            this.item.icon_alliance_rank.toolTipText = _loc1_.sectorStationListVO.allianceRank + Constants_XML_Ids.USERDATA_RANGS_ALLIANCE;
            this.item.icon_alliance_rank.gotoAndStop(_loc1_.sectorStationListVO.allianceRank);
            textfieldManager.setText(this.item.txt_copy_alliance,_loc1_.sectorStationListVO.allianceName);
         }
         this.item.btn_layer.btn_playerInfo.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
         this.item.btn_layer.btn_mail.toolTipText = Constants_XML_Ids.MAILMENU_TT_MESSAGE_SEND;
         this.item.btn_layer.btn_spy.toolTipText = Constants_XML_Ids.TERMS_SPY;
         this.item.btn_layer.btn_transport.toolTipText = GalaxyModel.spacePortData.playerHasSpaceport ? Constants_XML_Ids.TERMS_TRANSPORT : Constants_XML_Ids.TERMS_TRANSPORT_SPACEPORT_NEEDED;
         this.item.btn_layer.btn_transport.enableButton = GalaxyModel.userData.playerID != _loc1_.sectorStationListVO.playerID && GalaxyModel.spacePortData.playerHasSpaceport;
         this.item.btn_layer.x = this.CLOSE_X;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.btn_layer.btn_mail:
               this.onClickBtnMail();
               break;
            case this.item.btn_layer.btn_spy:
               this.onVisit();
               break;
            case this.item.btn_layer.btn_playerInfo:
               this.onPlayerInfo();
               break;
            case this.item.btn_layer.btn_transport:
               this.onTransport();
            default:
               super.onMouseClick(param1);
         }
      }
      
      private function onTransport() : void
      {
         if(GalaxyModel.spacePortData.isCooldownActive(GalaxyModel.userData.stationList.lastViewedOwnStationId))
         {
            layoutManager.showDialog(GalaxySpacePortInstantCooldownDialog.NAME,new GalaxySpacePortInstantDialogProperties(this.openSpacePort,GalaxyModel.userData.stationList.lastViewedOwnStationId));
         }
         else
         {
            this.openSpacePort();
         }
      }
      
      private function openSpacePort() : void
      {
         var _loc1_:OuterSpaceStationListScrollItemVO = scrollItemVO as OuterSpaceStationListScrollItemVO;
         layoutManager.showPanel(GalaxySpacePortPanel.NAME,new GalaxySpacePortPanelProperties(_loc1_.sectorStationListVO.playerName,_loc1_.sectorStationListVO.id));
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
      
      private function onPlayerInfo() : void
      {
         var _loc1_:OuterSpaceStationListScrollItemVO = scrollItemVO as OuterSpaceStationListScrollItemVO;
         var _loc2_:int = _loc1_.sectorStationListVO.playerID;
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(_loc2_));
      }
      
      private function onVisit() : void
      {
         var _loc1_:int = (scrollItemVO as OuterSpaceStationListScrollItemVO).sectorStationListVO.id;
         GalaxyModel.outerSpaceSectorData.joinStationAndSaveCurrentPosition(_loc1_);
      }
      
      private function foldIn() : void
      {
         GTweener.removeTweens(this.item.btn_layer);
         GTweener.to(this.item.btn_layer,0.3,{"x":this.CLOSE_X});
      }
      
      private function foldOut() : void
      {
         GTweener.removeTweens(this.item.btn_layer);
         GTweener.to(this.item.btn_layer,0.3,{"x":this.OPEN_X});
      }
      
      private function onClickBtnMail() : void
      {
         var _loc1_:OuterSpaceStationListScrollItemVO = scrollItemVO as OuterSpaceStationListScrollItemVO;
         var _loc2_:String = _loc1_.sectorStationListVO.playerName;
         var _loc3_:GalaxySendMessageDialogProperties = new GalaxySendMessageDialogProperties(_loc2_);
         GalaxyLayoutManager.getInstance().showDialog(GalaxySendMessageDialog.NAME,_loc3_);
      }
      
      override protected function onActiveStateChange() : void
      {
      }
      
      public function get item() : OuterSpaceListItemRandom
      {
         return _disp as OuterSpaceListItemRandom;
      }
   }
}

