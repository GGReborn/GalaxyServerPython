package com.goodgamestudios.galaxy.view.panels.ranking.honor.player
{
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerEntryVO;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerListItemVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerRankingListItem extends GalaxyScrollItem
   {
      
      public const SPECIAL_RANK_ROWS:int = 10;
      
      private var _playerID:int;
      
      public function GalaxyHonorPlayerRankingListItem(param1:MovieClip)
      {
         super(param1);
         param1.useHandCursor = param1.buttonMode = false;
         this.item.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.item.hit_name.mouseChildren = false;
         this.item.hit_name.gotoAndStop(1);
         this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = true;
         this.item.icon_faction.useHandCursor = this.item.icon_faction.buttonMode = false;
         this.item.icon_faction.mouseChildren = false;
         this.item.playerBorder.mouseEnabled = false;
      }
      
      private function onMouseClickHit(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this._playerID));
      }
      
      private function onRollOverHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(2);
      }
      
      private function onRollOutHit(param1:MouseEvent) : void
      {
         this.item.hit_name.gotoAndStop(1);
      }
      
      override protected function customFillItem() : void
      {
         super.customFillItem();
         this.item.gotoAndStop(1);
         var _loc1_:HonorRankingPlayerEntryVO = (scrollItemVO as HonorRankingPlayerListItemVO).rankVO;
         if(_loc1_.rank <= this.SPECIAL_RANK_ROWS)
         {
            this.item.gotoAndStop(2);
         }
         if(_loc1_.playerID != GalaxyModel.userData.playerID)
         {
            this.item.hit_name.addEventListener(MouseEvent.CLICK,this.onMouseClickHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
            this.item.hit_name.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
            this.item.hit_name.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            this.item.playerBorder.visible = false;
         }
         else
         {
            this.item.hit_name.useHandCursor = this.item.hit_name.buttonMode = false;
            this.item.playerBorder.visible = true;
         }
         this._playerID = _loc1_.playerID;
         textfieldManager.setText(this.item.txt_rank,String(_loc1_.rank));
         textfieldManager.setText(this.item.txt_honor,String(_loc1_.honorPoints));
         textfieldManager.setText(this.item.hit_name.txt_playername,_loc1_.userName,false);
         textfieldManager.setText(this.item.hit_name.txt_allianceName,_loc1_.allianceName,false);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.rewards.length)
         {
            if(_loc1_.rewards[_loc2_].rewardType == Constants_Resources.PREMIUM)
            {
               textfieldManager.setText(this.item.txt_premium,String(_loc1_.rewards[_loc2_].rewardAmount));
               break;
            }
            _loc2_++;
         }
         this.item.icon_faction.gotoAndStop(_loc1_.faction);
         this.item.icon_faction.toolTipText = _loc1_.faction + Constants_XML_Ids.NAMES_FACTION;
      }
      
      override public function reset() : void
      {
         textfieldManager.setText(this.item.txt_premium,"0");
         this.item.hit_name.toolTipText = null;
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
         super.reset();
      }
      
      public function get item() : HonorPlayerRankingListItem
      {
         return disp as HonorPlayerRankingListItem;
      }
      
      override public function remove() : void
      {
         super.remove();
         this.item.hit_name.toolTipText = null;
         this.item.hit_name.removeEventListener(MouseEvent.CLICK,this.onMouseClickHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OVER,this.onRollOverHit);
         this.item.hit_name.removeEventListener(MouseEvent.ROLL_OUT,this.onRollOutHit);
      }
   }
}

