package com.goodgamestudios.galaxy.view.panels.alliance.externalalliance
{
   import com.goodgamestudios.basic.view.BasicToolTipManager;
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceExternalMemberVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceExternalMemberlistScrollItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyExternalAllianceMemberlistListItem extends GalaxyScrollItem
   {
      
      public function GalaxyExternalAllianceMemberlistListItem(param1:MovieClip)
      {
         super(param1);
         this.item.useHandCursor = false;
      }
      
      override protected function customFillItem() : void
      {
         var _loc1_:AllianceExternalMemberVO = (scrollItemVO as AllianceExternalMemberlistScrollItemVO).memberVO;
         textfieldManager.setText(this.item.hit_name.txt_player_name,_loc1_.name);
         textfieldManager.setText(this.item.txt_level,String(_loc1_.level));
         textfieldManager.setText(this.item.txt_rank,String(_loc1_.playerRank));
         textfieldManager.setText(this.item.txt_honor,String(_loc1_.currentHonor));
         this.item.icon_rank.gotoAndStop(_loc1_.position);
         this.item.icon_rank.toolTipText = _loc1_.position + Constants_XML_Ids.ALLIANCEINFO_TT_USERSTATUS;
         textfieldManager.setText(this.item.txt_sector,String(Constants_Outerspace.getSectorNameByStationPosition(_loc1_.baseX,_loc1_.baseY)));
         this.item.hit_name.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
         this.item.hit_name.gotoAndStop(1);
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
      }
      
      private function onRollOverHit(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            _loc2_ = param1.target.toolTipText;
            if(_loc2_)
            {
               layoutManager.tooltipManager.show(param1.target.toolTipText,param1.target as DisplayObject);
            }
         }
         this.item.hit_name.gotoAndStop(2);
      }
      
      private function onRollOutHit(param1:MouseEvent) : void
      {
         if(BasicToolTipManager.TOOLTIP_LABEL in param1.target)
         {
            layoutManager.tooltipManager.hide();
         }
         this.item.hit_name.gotoAndStop(1);
      }
      
      private function onMouseClickHit(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties((scrollItemVO as AllianceExternalMemberlistScrollItemVO).memberVO.memberId));
      }
      
      override public function remove() : void
      {
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
      }
      
      public function get item() : AllianceExternalMemberlistItem
      {
         return disp as AllianceExternalMemberlistItem;
      }
   }
}

