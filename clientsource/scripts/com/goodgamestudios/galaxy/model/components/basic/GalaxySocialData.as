package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.basic.model.components.BasicSocialData;
   import flash.external.ExternalInterface;
   
   public class GalaxySocialData extends BasicSocialData
   {
      
      public static const EXTERNAL_SHARE_LEVELUP:String = "postLevelUpFeed";
      
      public static const EXTERNAL_SHARE_ACHIEVEMENT:String = "postAchievementFeed";
      
      public function GalaxySocialData()
      {
         super();
      }
      
      public function callJS(param1:String, param2:Array = null) : void
      {
         this.externalInterface(param1,param2);
      }
      
      override protected function externalInterface(param1:String, param2:Array = null) : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         super.externalInterface(param1,param2);
         try
         {
            switch(param1)
            {
               case EXTERNAL_SHARE_LEVELUP:
                  ExternalInterface.call(param1,param2[0],param2[1]);
                  break;
               case EXTERNAL_SHARE_ACHIEVEMENT:
                  ExternalInterface.call(param1,param2[0]);
            }
         }
         catch(error:SecurityError)
         {
         }
      }
   }
}

