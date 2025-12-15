package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import com.goodgamestudios.ui.scrolllist.ScrollItemVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorOneWeekLeaderboardItem
   {
      
      protected var disp:MovieClip;
      
      protected var scrollItemVO:ScrollItemVO;
      
      public function GalaxyHonorOneWeekLeaderboardItem(param1:MovieClip, param2:int)
      {
         super();
         this.disp = param1;
         param1.header.gotoAndStop(1);
         param1.body.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         param1.body.icon_honorGold.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "1";
         param1.body.icon_honorSilver.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "2";
         param1.body.icon_honorBronze.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "3";
         this.setRank(param2);
      }
      
      protected function addEventListener() : void
      {
         this.disp.header.useHandCursor = true;
         this.disp.header.buttonMode = true;
         this.disp.header.mouseChildren = false;
         this.disp.header.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.disp.header.addEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
         this.disp.header.addEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
      
      protected function removeEventListener() : void
      {
         this.disp.header.useHandCursor = false;
         this.disp.header.buttonMode = false;
         this.disp.header.mouseChildren = false;
         this.disp.header.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.disp.header.removeEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
         this.disp.header.removeEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.disp.header.gotoAndStop(2);
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         this.disp.header.gotoAndStop(1);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
      }
      
      public function resetValues() : void
      {
         this.textfieldManager.setText(this.disp.body.txt_honor,"-");
         this.textfieldManager.setText(this.disp.body.txt_rank,"-");
         this.textfieldManager.setText(this.disp.body.txt_gold,"-");
         this.textfieldManager.setText(this.disp.body.txt_silver,"-");
         this.textfieldManager.setText(this.disp.body.txt_bronze,"-");
         this.removeEventListener();
      }
      
      protected function setRank(param1:int) : void
      {
         this.disp.header.mc_number.gotoAndStop(param1);
         this.disp.body.gotoAndStop(param1);
      }
      
      public function get textfieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function destroy() : void
      {
         super.remove();
         this.disp.header.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.disp.header.removeEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
         this.disp.header.removeEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
   }
}

