package com.goodgamestudios.galaxy.view.dialogs.honor
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.basic.view.BasicCustomCursor;
   import com.goodgamestudios.galaxy.constants.Constants_Honor;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.honor.finisher.HonorFinisherVO;
   import com.goodgamestudios.galaxy.model.components.tooltip.GalaxyTooltipVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyRewardComponent;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyHonorFinisherDialogPropteries;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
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
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorFinisherDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyHonorFinisherDialog";
      
      private var allianceRewardComponent:GalaxyRewardComponent;
      
      private var speechBubbleLeft:GalaxyHonorSpeechBubble;
      
      private var speechBubbleRight:GalaxyHonorSpeechBubble;
      
      public function GalaxyHonorFinisherDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         loadBackGround(NAME);
         this.setStaticContent();
         this.allianceRewardComponent = new GalaxyRewardComponent(this.finisherDialog.allianceRewardComponent);
         this.allianceRewardComponent.iconScaleFac = 1;
         this.speechBubbleLeft = new GalaxyHonorSpeechBubble(this.finisherDialog.leftSpechBubble);
         this.speechBubbleRight = new GalaxyHonorSpeechBubble(this.finisherDialog.rightSpechBubble);
      }
      
      override public function show() : void
      {
         super.show();
         var _loc1_:HonorFinisherVO = this.finisherProperties.honorFinisherVO;
         this.setUserContent(_loc1_);
         this.setAllianceContent(_loc1_);
         this.setSpeechBubbleText(_loc1_);
         this.setDecoSlot(_loc1_);
         layoutManager.hidePanel(GalaxyRankingPanel.NAME);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.finisherDialog.btn_close:
               hide();
               break;
            case this.finisherDialog.btn_help:
               showSimpleHelpDialog(Constants_XML_Ids.HELPDIALOG_COPY_GALAXYRANKINGPANEL_HONOR);
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target is MovieClip)
         {
            this.showAdavancedTooltip(param1.target as MovieClip);
         }
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         layoutManager.tooltipManager.hideAdvancedTooltip();
      }
      
      private function showAdavancedTooltip(param1:MovieClip) : void
      {
         if(param1.ttvo)
         {
            layoutManager.tooltipManager.showAdvancedTooltip(param1.ttvo,param1);
         }
      }
      
      private function setDecoSlot(param1:HonorFinisherVO) : void
      {
         if(param1.rankingCategory != Constants_Honor.BEST_RANKING)
         {
            this.setLooserDeco();
         }
         else
         {
            this.setWinnerDeco(param1.userHonorRanking);
         }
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
         this.finisherDialog.decoSlot.mouseChildren = false;
         this.finisherDialog.decoSlot.ttvo = _loc2_;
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
         this.finisherDialog.decoSlot.gotoAndStop(2);
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.finisherDialog.decoSlot.assetHolder,0,0,0.65);
         this.finisherDialog.decoSlot.assetHolder.filters = [];
         this.setDecoToolTip(_loc2_);
      }
      
      private function setLooserDeco() : void
      {
         var _loc1_:GalaxyWorldObjectVO = GalaxyModel.challengeCupDecoData.getChallengeCupDecoVOByName(GalaxyWorldObjectCreator.NAME_CHALLENGECUPGOLD);
         var _loc2_:StringComponent = _loc1_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,this.finisherDialog.decoSlot.assetHolder,0,0,0.65);
         var _loc3_:ColorMatrix = new ColorMatrix();
         _loc3_.adjustSaturation(0.65);
         this.finisherDialog.decoSlot.assetHolder.filters = [_loc3_.filter];
         this.finisherDialog.decoSlot.gotoAndStop(1);
         this.setDecoToolTip(_loc1_);
      }
      
      private function setSpeechBubbleText(param1:HonorFinisherVO) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         switch(param1.rankingCategory)
         {
            case Constants_Honor.BEST_RANKING:
               _loc2_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_HIGHRANK_DOLPHIN_X;
               _loc3_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_HIGHRANK_BURT_X;
               _loc4_ = int(Math.random() * 3) + 1;
               break;
            case Constants_Honor.MID_RANKING:
               _loc2_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_MIDRANK_DOLPHIN_X;
               _loc3_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_MIDRANK_BURT_X;
               _loc4_ = int(Math.random() * 5) + 1;
               break;
            case Constants_Honor.LOW_RANKING:
               _loc2_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_LOWRANK_DOLPHIN_X;
               _loc3_ = Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_LOWRANK_BURT_X;
               _loc4_ = int(Math.random() * 5) + 1;
         }
         _loc2_ += _loc4_;
         _loc3_ += _loc4_;
         this.speechBubbleLeft.setText(_loc3_);
         this.speechBubbleRight.setText(_loc2_);
      }
      
      private function setUserContent(param1:HonorFinisherVO) : void
      {
         textFieldManager.setText(this.finisherDialog.txt_space_cash,param1.userReward[0].rewardAmount.toString());
         textFieldManager.setText(this.finisherDialog.txt_user_ranking,param1.userHonorPoints.toString());
         textFieldManager.setText(this.finisherDialog.user_ranking_item.txt_ranking,param1.userHonorRanking.toString());
      }
      
      private function setAllianceContent(param1:HonorFinisherVO) : void
      {
         if(GalaxyModel.ownAllianceData.playerIsAllied)
         {
            this.setAllianceContentVisibility(true);
            this.allianceRewardComponent.setRewards(param1.allianceReward);
            textFieldManager.setText(this.finisherDialog.txt_alliance_ranking,param1.allianceHonorPoints.toString());
            textFieldManager.setText(this.finisherDialog.alliance_ranking_item.txt_ranking,param1.allianceHonorRanking.toString());
         }
         else
         {
            this.setAllianceContentVisibility(false);
         }
      }
      
      private function setAllianceContentVisibility(param1:Boolean) : void
      {
         this.finisherDialog.alliance_ranking_item.visible = param1;
         this.finisherDialog.icon_honor_alliance.visible = param1;
         this.finisherDialog.txt_alliance_ranking.visible = param1;
         this.finisherDialog.txt_not_in_Alliance.visible = !param1;
         if(param1)
         {
            this.allianceRewardComponent.show();
         }
         else
         {
            this.allianceRewardComponent.hide();
         }
      }
      
      private function setStaticContent() : void
      {
         textFieldManager.saveAndSetText(this.finisherDialog.txt_title,Constants_XML_Ids.RANKING_TITLE_HONOR_RANKING_FINISHED);
         textFieldManager.saveAndSetText(this.finisherDialog.txt_copy,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED);
         textFieldManager.saveAndSetText(this.finisherDialog.txt_title_user_ranking,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_USER_RANK);
         textFieldManager.saveAndSetText(this.finisherDialog.txt_title_alliance_ranking,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_ALLIANCE_RANK);
         textFieldManager.saveAndSetText(this.finisherDialog.txt_not_in_Alliance,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_NO_ALLIANCE);
         this.finisherDialog.icon_spacecash.toolTipText = Constants_XML_Ids.TERMS_TT_PREMIUM_CURRENCY;
         this.finisherDialog.icon_honor_alliance.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.finisherDialog.icon_honor_user.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.finisherDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.finisherDialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
      }
      
      private function get finisherProperties() : GalaxyHonorFinisherDialogPropteries
      {
         return properties as GalaxyHonorFinisherDialogPropteries;
      }
      
      private function get finisherDialog() : HonorCycleFinisherDialog
      {
         return disp as HonorCycleFinisherDialog;
      }
   }
}

