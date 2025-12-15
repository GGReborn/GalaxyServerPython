package com.goodgamestudios.galaxy.view.components.playerinfo
{
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.outerspace.OwnerStationListVO;
   import com.goodgamestudios.galaxy.model.components.playerinfo.PlayerInfoBaseListItemVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyOwnAlliancePlayerInfoBaseListItem extends GalaxyScrollItem
   {
      
      public function GalaxyOwnAlliancePlayerInfoBaseListItem(param1:MovieClip)
      {
         super(param1);
         this.item.buttonMode = this.item.useHandCursor = true;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         super.onMouseClick(param1);
         switch(param1.target)
         {
            case this.item.btn_spy:
               this.onSpyBase();
         }
      }
      
      override protected function customFillItem() : void
      {
         this.item.txt_copy_costEnergy.visible = false;
         this.item.btn_attack.enableButton = false;
         this.item.btn_conquer.enableButton = false;
         this.item.icon_attack_cost.toolTipText = Constants_XML_Ids.TERMS_ATTACK_COST;
         this.item.btn_spy.toolTipText = Constants_XML_Ids.TERMS_SPY;
         this.item.btn_attack.toolTipText = Constants_XML_Ids.TERMS_ATTACK;
         this.item.btn_conquer.toolTipText = Constants_XML_Ids.TERMS_COMING_SOON;
         this.item.icon_basetype.toolTipText = Constants_XML_Ids.TERMS_BASE_MAIN;
         var _loc1_:OwnerStationListVO = (scrollItemVO as PlayerInfoBaseListItemVO).baseVO;
         textfieldManager.setText(this.item.txt_copy_basename,_loc1_.name);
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

