package com.goodgamestudios.galaxy.view.helper
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   
   public class GalaxyTimeStringHelper
   {
      
      public static const TEXTID_OVER_24H:String = "terms_tt_time_large";
      
      public static const TEXTID_UNDER_24H:String = "terms_tt_time_small";
      
      public function GalaxyTimeStringHelper()
      {
         super();
      }
      
      public static function getToolTipTime(param1:Number) : String
      {
         return TimeStringHelper.getTextIdFormattedTimeString(param1,TEXTID_OVER_24H,TEXTID_UNDER_24H,GalaxyModel.languageData.getTextById);
      }
   }
}

