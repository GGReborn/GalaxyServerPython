package com.goodgamestudios.galaxy.view.dialogs.playerinfo
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerInfoVO;
   import com.goodgamestudios.galaxy.model.components.playerinfo.PlayerInfoBaseListItemVO;
   import com.goodgamestudios.galaxy.view.components.playerinfo.GalaxyOwnAlliancePlayerInfoBaseListItem;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxySendMessageDialog;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorMedalCountComponent;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxySendMessageDialogProperties;
   import com.goodgamestudios.ui.scrolllist.ItemScrollList;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyOwnAlliancePlayerInfoDialog extends GalaxyDialog
   {
      
      public static const SCROLLSTEP:int = 6;
      
      public static const NAME:String = "GalaxyOwnAlliancePlayerInfoDialog";
      
      private var baseListComponent:ItemScrollList;
      
      private var medalComponent:GalaxyHonorMedalCountComponent;
      
      public function GalaxyOwnAlliancePlayerInfoDialog(param1:Sprite)
      {
         super(param1 as Sprite);
      }
      
      override protected function init() : void
      {
         super.init();
         this.baseListComponent = new ItemScrollList(this.dialog.mc_itemContainer,this.dialog);
         this.baseListComponent.scrollStep = SCROLLSTEP;
         this.baseListComponent.scrollItemClass = GalaxyOwnAlliancePlayerInfoBaseListItem;
         this.medalComponent = new GalaxyHonorMedalCountComponent(this.dialog);
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.USERINFO_TITLE_USERINFO);
         this.dialog.icon_sector.toolTipText = Constants_XML_Ids.TERMS_SECTOR;
         this.dialog.icon_rank.toolTipText = Constants_XML_Ids.TERMS_USER_RANK;
         this.dialog.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.dialog.btn_show_alliance_info.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCEINFO_SHOW_LOCKED;
         this.dialog.btn_show_alliance_info.enableButton = false;
         textFieldManager.saveAndSetText(this.dialog.txt_title_actions,GenericTextIds.COMMON_OPTIONS);
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.USERINFO_TITLE_USERINFO);
         textFieldManager.saveAndSetText(this.dialog.txt_invite_alliance,Constants_XML_Ids.USERINFO_COPY_INVITATION_SEND);
         textFieldManager.saveAndSetText(this.dialog.txt_send_message,Constants_XML_Ids.USERINFO_COPY_MESSAGE_SEND);
         textFieldManager.saveAndSetText(this.dialog.txt_add_friend,Constants_XML_Ids.FRIENDMENU_COPY_INVITATION_SEND);
         this.dialog.btn_invite_to_alliance.toolTipText = Constants_XML_Ids.ALLIANCEMENU_TT_ALLIANCEINFO_SHOW_LOCKED;
      }
      
      override public function destroy() : void
      {
         this.baseListComponent.remove();
         super.destroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.dialog.btn_close:
               hide();
               break;
            case this.dialog.btn_send_msg:
               this.onSendMsg();
         }
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         var _loc1_:int = GalaxyPlayerInfoDialogProperties(properties).playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         if(_loc2_ == null)
         {
            this.requestOwnerInfo();
            return;
         }
         this.setBtnStates(_loc2_);
         this.parsePlayerInfo(_loc2_);
      }
      
      private function requestOwnerInfo() : void
      {
         var _loc1_:int = GalaxyPlayerInfoDialogProperties(properties).playerID;
         GalaxyModel.ownerData.ownerInfoAddedSignal.add(this.onOwnerInfoAdded);
         GalaxyModel.ownerData.requestOwnerInfo(_loc1_);
      }
      
      private function onOwnerInfoAdded() : void
      {
         GalaxyModel.ownerData.ownerInfoAddedSignal.remove(this.onOwnerInfoAdded);
         var _loc1_:int = GalaxyPlayerInfoDialogProperties(properties).playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         if(_loc2_ == null)
         {
            hide();
            return;
         }
         this.setBtnStates(_loc2_);
         this.parsePlayerInfo(_loc2_);
      }
      
      private function parsePlayerInfo(param1:OwnerInfoVO) : void
      {
         textFieldManager.setText(this.dialog.txt_copy_playername,param1.playerName);
         textFieldManager.setText(this.dialog.txt_copy_playerrank,String(param1.playerRank));
         textFieldManager.setText(this.dialog.txt_copy_playersector,Constants_Outerspace.getSectorNameByStationPosition(param1.stationsPosList[0].x,param1.stationsPosList[0].y));
         textFieldManager.setText(this.dialog.txt_copy_alliancename,param1.isInAlliance ? param1.allianceName : "---");
         textFieldManager.setText(this.dialog.txt_copy_playerlevel,String(param1.playerLevel));
         textFieldManager.setText(this.dialog.txt_copy_honorrank,String(param1.currentHonor));
         this.medalComponent.setMedalCount(param1.medalCountVO);
         this.dialog.icon_faction.gotoAndStop(param1.factionId + 1);
         var _loc2_:int = int(param1.stationsPosList.length);
         this.baseListComponent.clear();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.baseListComponent.pushContent(new PlayerInfoBaseListItemVO(param1.stationsPosList[_loc3_],param1.playerName));
            _loc3_++;
         }
         if(_loc2_ > 0)
         {
            this.baseListComponent.initList(0);
         }
      }
      
      private function setBtnStates(param1:OwnerInfoVO) : void
      {
         this.dialog.btn_invite_to_alliance.visible = false;
         this.dialog.btn_show_alliance_info.visible = true;
         this.dialog.btn_show_alliance_info.enableButton = false;
      }
      
      private function onSendMsg() : void
      {
         var _loc1_:int = GalaxyPlayerInfoDialogProperties(properties).playerID;
         var _loc2_:OwnerInfoVO = GalaxyModel.ownerData.getOwnerInfoVO(_loc1_);
         layoutManager.showDialog(GalaxySendMessageDialog.NAME,new GalaxySendMessageDialogProperties(_loc2_.playerName));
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
      
      public function get dialog() : PlayerInfoDialog
      {
         return disp as PlayerInfoDialog;
      }
   }
}

