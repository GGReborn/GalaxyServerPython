package com.goodgamestudios.galaxy.view.dialogs.honor
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.honor.teaser.PlayerHonorVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyHonorTeaserDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.panels.ranking.GalaxyRankingPanel;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.gskinner.motion.GTweener;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyHonorTeaserDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyHonorTeaserDialog";
      
      private const INFOLAYER_HIDE_Y_POSITION:Number = 255;
      
      private const INFOLAYER_SHOW_Y_POSITION:Number = 0;
      
      private var speechBubbleLeft:GalaxyHonorSpeechBubble;
      
      private var speechBubbleRight:GalaxyHonorSpeechBubble;
      
      public function GalaxyHonorTeaserDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.speechBubbleLeft = new GalaxyHonorSpeechBubble(this.teaserDialog.leftSpechBubble);
         this.speechBubbleRight = new GalaxyHonorSpeechBubble(this.teaserDialog.rightSpechBubble);
         this.setStaticTextFields();
         this.loadExplosionBG();
         this.setChars();
         this.setScrollRectLayer();
      }
      
      private function setScrollRectLayer() : void
      {
         this.teaserDialog.info_layer_wrapper.scrollRect = new Rectangle(0,0,this.teaserDialog.info_layer_wrapper.width,this.teaserDialog.info_layer_wrapper.height);
         this.teaserDialog.info_layer_wrapper.info_layer.y = this.INFOLAYER_HIDE_Y_POSITION;
         this.teaserDialog.info_layer_wrapper.mouseChildren = false;
         this.teaserDialog.info_layer_wrapper.mouseEnabled = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.setHonorRankingTextFields();
         this.setSpeechBubbleText();
         GalaxyModel.honorTeaserData.startDurationTimer();
      }
      
      override public function hide() : void
      {
         CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_HONOR_NEXT_TEASER_SHOW);
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.honorTimeData.honorRestTimeSignal.add(this.onCycleHonorTimeChanged);
         GalaxyModel.honorTeaserData.dialogSAhowDurationOverSignal.add(this.onDurationOver);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.honorTimeData.honorRestTimeSignal.remove(this.onCycleHonorTimeChanged);
         GalaxyModel.honorTeaserData.dialogSAhowDurationOverSignal.remove(this.onDurationOver);
         super.removeEventsOnHide();
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target != this.teaserDialog.icon_info)
         {
            return;
         }
         this.removeDurationSignal();
         this.showInfoLayer();
      }
      
      override protected function onMouseOut(param1:MouseEvent) : void
      {
         super.onMouseOut(param1);
         if(param1.target == this.teaserDialog.icon_info)
         {
            this.hideInfoLayer();
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         switch(param1.target)
         {
            case this.teaserDialog.btn_close:
               this.hide();
               break;
            case this.teaserDialog.btn_ranking:
               this.hide();
               layoutManager.showPanel(GalaxyRankingPanel.NAME);
         }
      }
      
      private function setStaticTextFields() : void
      {
         textFieldManager.saveAndSetText(this.teaserDialog.txt_title_countdown,Constants_XML_Ids.TERMS_HONOR_RANKING_COUNTDOWN);
         textFieldManager.saveAndSetText(this.teaserDialog.txt_presentation,Constants_XML_Ids.RANKING_COPY_HONOR_TEASER_TITLE);
         textFieldManager.saveAndSetText(this.teaserDialog.txt_title_ranking,Constants_XML_Ids.RANKING_COPY_HONOR_RANKING_FINISHED_USER_RANK);
         textFieldManager.saveAndSetText(this.teaserDialog.txt_title_countdown,Constants_XML_Ids.TERMS_HONOR_RANKING_COUNTDOWN);
         textFieldManager.saveAndSetText(this.teaserDialog.info_layer_wrapper.info_layer.txt_info,Constants_XML_Ids.RANKING_COPY_HONOR_TEASER_INFO);
         this.teaserDialog.info_layer_wrapper.info_layer.txt_info.autoSize = TextFieldAutoSize.LEFT;
         this.teaserDialog.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         this.teaserDialog.icon_ranking.toolTipText = Constants_XML_Ids.TERMS_HONOR_RANKING;
         this.teaserDialog.btn_ranking.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_TEASER_RANKING;
         this.teaserDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.teaserDialog.countdown_bg.toolTipText = Constants_XML_Ids.TERMS_HONOR_RANKING_COUNTDOWN;
         this.teaserDialog.txt_countdown.mouseEnabled = false;
      }
      
      private function setHonorRankingTextFields() : void
      {
         var _loc1_:PlayerHonorVO = this.teaserProperties.teaserVO;
         textFieldManager.setText(this.teaserDialog.txt_honor_points,_loc1_.honorPoints.toString());
         textFieldManager.setText(this.teaserDialog.txt_ranking,_loc1_.honorRanking.toString());
      }
      
      private function setSpeechBubbleText() : void
      {
         var _loc1_:int = int(Math.random() * 18) + 1;
         var _loc2_:String = Constants_XML_Ids.RANKING_COPY_HONOR_TEASER_BURT_X + _loc1_;
         var _loc3_:String = Constants_XML_Ids.RANKING_COPY_HONOR_TEASER_DOLPHIN_X + _loc1_;
         this.speechBubbleLeft.setText(_loc2_);
         this.speechBubbleRight.setText(_loc3_);
      }
      
      private function showInfoLayer() : void
      {
         this.tweenInfoLayer(this.INFOLAYER_SHOW_Y_POSITION);
      }
      
      private function tweenInfoLayer(param1:Number) : void
      {
         GTweener.removeTweens(this.teaserDialog.info_layer_wrapper.info_layer);
         GTweener.to(this.teaserDialog.info_layer_wrapper.info_layer,0.1,{"y":param1});
      }
      
      private function hideInfoLayer() : void
      {
         this.tweenInfoLayer(this.INFOLAYER_HIDE_Y_POSITION);
      }
      
      private function onDurationOver() : void
      {
         this.hide();
      }
      
      private function removeDurationSignal() : void
      {
         GalaxyModel.honorTeaserData.dialogSAhowDurationOverSignal.remove(this.onDurationOver);
      }
      
      private function onCycleHonorTimeChanged(param1:Number) : void
      {
         textFieldManager.setText(this.teaserDialog.txt_countdown,TimeStringHelper.getHoureMinuteSecondTimeString(param1 * Constants_Time.MILLISEC2SEC));
      }
      
      private function setChars() : void
      {
         WodPicHelper.addWodPicWithClassName("Npc_7",this.teaserDialog.charHolder1,0,0,0.8,true);
         WodPicHelper.addWodPicWithClassName("Npc_8",this.teaserDialog.charHolder2,0,0,0.8,true);
         this.teaserDialog.charHolder2.getChildAt(0).scaleX = this.teaserDialog.charHolder2.getChildAt(0).scaleX * -1;
      }
      
      private function loadExplosionBG() : void
      {
         WodPicHelper.addWodPicWithClassName("HonorDialogExplosionAsset",this.teaserDialog.bg);
      }
      
      private function get teaserProperties() : GalaxyHonorTeaserDialogProperties
      {
         return properties as GalaxyHonorTeaserDialogProperties;
      }
      
      private function get teaserDialog() : HonorTeaserDialog
      {
         return disp as HonorTeaserDialog;
      }
   }
}

