package com.goodgamestudios.galaxy.view.components.playerinfo
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerStationListVO;
   import com.goodgamestudios.galaxy.model.components.playerinfo.PlayerInfoBaseListItemVO;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanel;
   import com.goodgamestudios.galaxy.view.panels.spaceport.GalaxySpacePortPanelProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyPlayerInfoBaseListItem extends GalaxyScrollItem
   {
      
      public function GalaxyPlayerInfoBaseListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         super.onMouseClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.btn_spy:
               this.onSpyBase();
               break;
            case this.item.btn_transport:
               this.onTransportToBase();
         }
      }
      
      private function onTransportToBase() : void
      {
         var _loc1_:OwnerStationListVO = (scrollItemVO as PlayerInfoBaseListItemVO).baseVO;
         var _loc2_:String = (scrollItemVO as PlayerInfoBaseListItemVO).playerName;
         layoutManager.hideAllDialogs();
         layoutManager.showPanel(GalaxySpacePortPanel.NAME,new GalaxySpacePortPanelProperties(_loc2_,_loc1_.id));
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:OwnerStationListVO = (scrollItemVO as PlayerInfoBaseListItemVO).baseVO;
         textfieldManager.setText(this.item.txt_copy_basename,_loc1_.name,false);
         this.item.btn_spy.toolTipText = Constants_XML_Ids.TERMS_SPY;
         this.item.btn_transport.toolTipText = Constants_XML_Ids.TERMS_TRANSPORT;
         this.item.icon_basetype.toolTipText = Constants_XML_Ids.TERMS_BASE_MAIN;
         if(GalaxyModel.spacePortData.playerHasSpaceport)
         {
            this.item.btn_transport.enableButton = true;
            this.item.btn_transport.toolTipText = Constants_XML_Ids.TERMS_TRANSPORT;
         }
         else
         {
            this.item.btn_transport.enableButton = false;
            this.item.btn_transport.toolTipText = Constants_XML_Ids.TERMS_TRANSPORT_SPACEPORT_NEEDED;
         }
      }
      
      private function onSpyBase() : void
      {
         var _loc1_:OwnerStationListVO = (scrollItemVO as PlayerInfoBaseListItemVO).baseVO;
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_JOIN_STATION,[_loc1_.id]);
      }
      
      public function get item() : PlayerInfoBaseListItem
      {
         return disp as PlayerInfoBaseListItem;
      }
   }
}

