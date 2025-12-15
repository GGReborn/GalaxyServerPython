package com.goodgamestudios.galaxy.view.dialogs.honor
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.components.honor.MedalCountVO;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   
   public class GalaxyHonorMedalCountComponent
   {
      
      private var _disp:MovieClip;
      
      public function GalaxyHonorMedalCountComponent(param1:MovieClip)
      {
         super();
         this._disp = param1;
      }
      
      public function setMedalCount(param1:MedalCountVO) : void
      {
         this.honorComponent.icon_honor_gold.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "1";
         this.honorComponent.icon_honor_silver.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "2";
         this.honorComponent.icon_honor_bronze.toolTipText = Constants_XML_Ids.RANKING_TT_HONOR_RANKING_RANK + GalaxyToolTipManager.ID_PARAM_SEPERATOR + "3";
         this.textFieldManager.setText(this.honorComponent.txt_honor_gold,param1.goldCount.toString());
         this.textFieldManager.setText(this.honorComponent.txt_honor_silver,param1.silverCount.toString());
         this.textFieldManager.setText(this.honorComponent.txt_honor_bronze,param1.bronzeCount.toString());
      }
      
      private function get honorComponent() : MovieClip
      {
         return this._disp as MovieClip;
      }
      
      private function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

