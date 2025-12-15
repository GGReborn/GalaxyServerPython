package com.goodgamestudios.galaxy.view.panels.dailyquest.dailycheckin
{
   import com.goodgamestudios.galaxy.model.components.dailycheckin.vo.DailyCheckinDayVO;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.filters.GlowFilter;
   
   public class DailyCheckinDayItem
   {
      
      public static var glowFilter:GlowFilter;
      
      public static const WIDTH:Number = 57.7;
      
      public static const HEIGHT:Number = 33.55;
      
      private static const GLOW_COLOR:uint = 634253;
      
      private static const GLOW_BLUR:Number = 4;
      
      private static const GLOW_ALPHA:Number = 4;
      
      private static const TXTCOLOR_CHECKEDIN:int = 4390848;
      
      private static const TXTCOLOR_CURRENT_MONTH:int = 2061232;
      
      private static const TXTCOLOR_NOT_CURRENT_MONTH:int = 8502;
      
      private var element:DailyCheckinDayVO;
      
      private var _dayItem:DayItem;
      
      public function DailyCheckinDayItem(param1:DailyCheckinDayVO)
      {
         super();
         if(glowFilter == null)
         {
            DailyCheckinDayItem.glowFilter = new GlowFilter(GLOW_COLOR,GLOW_ALPHA,GLOW_BLUR,GLOW_BLUR);
         }
         this.element = param1;
         this._dayItem = new DayItem();
         this._dayItem.todayIndicator.visible = false;
         if(param1.isCurrentMonth)
         {
            if(param1.isCheckedIn)
            {
               this._dayItem.txt_day.textColor = TXTCOLOR_CHECKEDIN;
               this._dayItem.txt_day.filters = [glowFilter];
               this._dayItem.gotoAndStop(3);
            }
            else
            {
               this._dayItem.txt_day.textColor = TXTCOLOR_CURRENT_MONTH;
               this._dayItem.gotoAndStop(2);
            }
            if(param1.isToday)
            {
               this._dayItem.todayIndicator.visible = true;
            }
         }
         else
         {
            this._dayItem.txt_day.textColor = TXTCOLOR_NOT_CURRENT_MONTH;
            this._dayItem.gotoAndStop(1);
         }
         this.textFieldManager.setText(this._dayItem.txt_day,param1.day.toString());
      }
      
      public function get x() : int
      {
         return this._dayItem.x;
      }
      
      public function set x(param1:int) : void
      {
         this._dayItem.x = param1;
      }
      
      public function get y() : int
      {
         return this._dayItem.y;
      }
      
      public function set y(param1:int) : void
      {
         this._dayItem.y = param1;
      }
      
      public function destroy() : void
      {
         if(this._dayItem.parent != null)
         {
            this._dayItem.parent.removeChild(this._dayItem);
         }
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      public function get dayItem() : DayItem
      {
         return this._dayItem;
      }
   }
}

