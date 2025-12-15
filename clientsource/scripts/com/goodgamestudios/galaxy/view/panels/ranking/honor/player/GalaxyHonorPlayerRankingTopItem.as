package com.goodgamestudios.galaxy.view.panels.ranking.honor.player
{
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ranking.honor.vo.HonorRankingPlayerEntryVO;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.GalaxyPlayerInfoDialog;
   import com.goodgamestudios.galaxy.view.dialogs.playerinfo.properties.GalaxyPlayerInfoDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.ranking.honor.GalaxyHonorRankingTopItem;
   import com.goodgamestudios.galaxy.view.tooltips.GalaxyDynamicElementTooltip;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementFull;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementHeader;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementRightText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.DynamicToolTipElementSingleText;
   import com.goodgamestudios.galaxy.view.tooltips.elements.IDynamicToolTipElement;
   import com.goodgamestudios.galaxy.view.tooltips.properties.GalaxyDynamicElementTooltipProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorPlayerRankingTopItem extends GalaxyHonorRankingTopItem
   {
      
      private static const CUP_SCALE:Number = 0.4;
      
      private var playerId:int;
      
      public function GalaxyHonorPlayerRankingTopItem(param1:MovieClip, param2:int)
      {
         super(param1,param2);
         this.topItem.gotoAndStop(1);
         param1.body.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         param1.body.icon_premium.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         param1.body.iconHolder.addEventListener(MouseEvent.ROLL_OVER,this.onDecoMouseOver);
         param1.body.iconHolder.addEventListener(MouseEvent.ROLL_OUT,this.onDecoMouseOut);
      }
      
      override public function resetValues() : void
      {
         super.resetValues();
         this.playerId = 0;
         textfieldManager.setText(this.topItem.header.txt_playerName,"");
         textfieldManager.setText(this.topItem.header.txt_allianceName,"");
         textfieldManager.setText(this.topItem.body.txt_honor,"-");
         textfieldManager.setText(this.topItem.body.txt_premium,"-");
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
      }
      
      public function setValues(param1:HonorRankingPlayerEntryVO) : void
      {
         this.playerId = param1.playerID;
         textfieldManager.setText(this.topItem.header.txt_playerName,String(param1.userName));
         textfieldManager.setText(this.topItem.header.txt_allianceName,String(param1.allianceName));
         textfieldManager.setText(this.topItem.body.txt_honor,String(param1.honorPoints));
         var _loc2_:int = 0;
         while(_loc2_ < param1.rewards.length)
         {
            if(param1.rewards[_loc2_].rewardType == Constants_Resources.PREMIUM)
            {
               textfieldManager.setText(this.topItem.body.txt_premium,String(param1.rewards[_loc2_].rewardAmount));
               break;
            }
            _loc2_++;
         }
         if(this.playerId > 0 && this.playerId != GalaxyModel.userData.playerID)
         {
            disp.mouseEnabled = true;
            disp.header.toolTipText = Constants_XML_Ids.TERMS_USER_INFO;
            addEventListener();
         }
      }
      
      override protected function setRank(param1:int) : void
      {
         super.setRank(param1);
         this.setWinnerDeco(param1);
      }
      
      private function onDecoMouseOver(param1:MouseEvent) : void
      {
         if(param1.target.ttvo)
         {
            layoutManager.tooltipManager.showAdvancedTooltip(param1.target.ttvo,param1.target as DisplayObject);
         }
      }
      
      private function onDecoMouseOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      private function setDecoToolTip(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:GalaxyTooltipVO = new GalaxyTooltipVO();
         _loc2_.advancedTooltipID = GalaxyDynamicElementTooltip.NAME;
         _loc2_.cursorStyle = BasicCustomCursor.CURSOR_HAND;
         var _loc3_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = _loc3_.baseID;
         var _loc5_:Vector.<IDynamicToolTipElement> = new Vector.<IDynamicToolTipElement>();
         _loc5_.push(new DynamicToolTipElementHeader(_loc4_ + Constants_XML_Ids.BUILDING_NAME));
         _loc5_.push(new DynamicToolTipElementSingleText(param1.wodId + Constants_XML_Ids.BUILDING_INFO));
         _loc5_.push(new DynamicToolTipElementRightText(Constants_XML_Ids.DECORATION_TT_SHORT_INFO));
         var _loc6_:BoostComponent = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
         _loc5_.push(new DynamicToolTipElementFull(Constants_XML_Ids.BUILDMENU_TT_DECORATION_EFFECT_VALUE,[_loc6_.boostValue],null,new Icon_BoosterDeco()));
         _loc2_.advancedTooltipProperties = new GalaxyDynamicElementTooltipProperties(_loc5_);
         disp.body.iconHolder.mouseEnabled = true;
         disp.body.iconHolder.mouseChildren = false;
         disp.body.iconHolder.ttvo = _loc2_;
      }
      
      private function setWinnerDeco(param1:int) : void
      {
         var _loc2_:GalaxyWorldObjectVO = null;
         switch(param1)
         {
            case 1:
               _loc2_ = GalaxyModel.challengeCupDecoData.getChallengeCupDecoVOByName(GalaxyWorldObjectCreator.NAME_CHALLENGECUPGOLD);
               break;
            case 2:
               _loc2_ = GalaxyModel.challengeCupDecoData.getChallengeCupDecoVOByName(GalaxyWorldObjectCreator.NAME_CHALLENGECUPSILVER);
               break;
            case 3:
               _loc2_ = GalaxyModel.challengeCupDecoData.getChallengeCupDecoVOByName(GalaxyWorldObjectCreator.NAME_CHALLENGECUPBRONZE);
         }
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,disp.body.iconHolder,0,0,CUP_SCALE);
         this.setDecoToolTip(_loc2_);
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         layoutManager.showDialog(GalaxyPlayerInfoDialog.NAME,new GalaxyPlayerInfoDialogProperties(this.playerId));
      }
      
      public function get topItem() : HonorPlayerRankingTopItem
      {
         return disp as HonorPlayerRankingTopItem;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         disp.body.iconHolder.removeEventListener(MouseEvent.ROLL_OVER,this.onDecoMouseOver);
         disp.body.iconHolder.removeEventListener(MouseEvent.ROLL_OUT,this.onDecoMouseOut);
      }
   }
}

