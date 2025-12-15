package com.goodgamestudios.galaxy.view.dialogs.portalwarp
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.DisplayObject;
   
   public class GalaxyPortalWarpStatusItem
   {
      
      private var _disp:DisplayObject;
      
      public function GalaxyPortalWarpStatusItem(param1:DisplayObject)
      {
         super();
         this._disp = param1;
      }
      
      public function set restInSeconds(param1:Number) : void
      {
         var _loc2_:String = TimeStringHelper.getShortTimeStringBySeconds(param1,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
         this.textFieldManager.setText(this.item.txt_loaded_countdown,_loc2_);
         if(param1 > 0)
         {
            this.item.controlLamp.gotoAndStop(1);
            this.textFieldManager.saveAndSetText(this.item.txt_loaded_status,Constants_XML_Ids.PORTALWARPS_COPY_CHARGING);
         }
         else
         {
            this.item.controlLamp.gotoAndStop(2);
            this.textFieldManager.saveAndSetText(this.item.txt_loaded_status,Constants_XML_Ids.PORTALWARPS_COPY_READY);
         }
      }
      
      public function setNum(param1:int) : void
      {
         this.item.num_item.gotoAndStop(param1);
      }
      
      private function get item() : WarpStatsItem
      {
         return this._disp as WarpStatsItem;
      }
      
      private function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

