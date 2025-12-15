package com.goodgamestudios.galaxy.view.panels.ranking.honor.leaderboard
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyHonorAllTimeLeaderboadItem
   {
      
      protected var disp:MovieClip;
      
      protected var rank:int;
      
      public function GalaxyHonorAllTimeLeaderboadItem(param1:MovieClip, param2:int)
      {
         super();
         this.disp = param1;
         this.rank = param2;
         param1.icon_honor.toolTipText = Constants_XML_Ids.TERMS_HONOR;
         param1.icon_honorGold.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "1";
         param1.icon_honorSilver.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "2";
         param1.icon_honorBronze.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "3";
         param1.nameplate.gotoAndStop(1);
      }
      
      protected function addEventListener() : void
      {
         this.disp.nameplate.useHandCursor = true;
         this.disp.nameplate.buttonMode = true;
         this.disp.nameplate.mouseChildren = false;
         this.disp.nameplate.mouseEnabled = true;
         this.disp.nameplate.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.disp.nameplate.addEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
         this.disp.nameplate.addEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
      
      protected function removeEventListener() : void
      {
         this.disp.nameplate.useHandCursor = false;
         this.disp.nameplate.buttonMode = false;
         this.disp.nameplate.mouseChildren = false;
         this.disp.nameplate.mouseEnabled = false;
         this.disp.nameplate.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.disp.nameplate.removeEventListener(MouseEvent.ROLL_OVER,this.onMouseOver);
         this.disp.nameplate.removeEventListener(MouseEvent.ROLL_OUT,this.onMouseOut);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         this.disp.nameplate.gotoAndStop(2);
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         this.disp.nameplate.gotoAndStop(1);
      }
      
      public function resetValues() : void
      {
         this.textfieldManager.setText(this.disp.txt_rank,this.rank.toString());
         this.textfieldManager.setText(this.disp.txt_honor,"-");
         this.textfieldManager.setText(this.disp.txt_honorGold,"-");
         this.textfieldManager.setText(this.disp.txt_honorSilver,"-");
         this.textfieldManager.setText(this.disp.txt_honorBronze,"-");
         this.removeEventListener();
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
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
      }
   }
}

