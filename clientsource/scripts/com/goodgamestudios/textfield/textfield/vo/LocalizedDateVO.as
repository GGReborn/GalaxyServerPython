package com.goodgamestudios.textfield.textfield.vo
{
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import flash.globalization.DateTimeFormatter;
   import flash.globalization.DateTimeStyle;
   
   public class LocalizedDateVO extends AbstractTextContentVO
   {
      
      public static const NAME:String = "LocalizedDateVO";
      
      private var _currentDate:Date;
      
      private var _dateFormatter:DateTimeFormatter;
      
      private var _dateStyle:String;
      
      private var _timeStyle:String;
      
      public function LocalizedDateVO(param1:String = null, param2:String = null)
      {
         super();
         this._currentDate = new Date();
         if(!param1)
         {
            this._dateFormatter = new DateTimeFormatter(GGSCountryController.instance.currentCountry.flashLocaleId);
            this._dateFormatter.setDateTimePattern("d MMMM yyyy");
            return;
         }
         this._dateStyle = param1;
         if(param2)
         {
            this._timeStyle = param2;
         }
         else
         {
            this._timeStyle = DateTimeStyle.NONE;
         }
         this._dateFormatter = new DateTimeFormatter(GGSCountryController.instance.currentCountry.flashLocaleId,this._dateStyle,this._timeStyle);
      }
      
      public function getDate() : String
      {
         return this._dateFormatter.format(this._currentDate);
      }
      
      public function setCustomPattern(param1:String) : void
      {
         this._dateFormatter.setDateTimePattern(param1);
      }
      
      public function changeStyles(param1:String, param2:String = null) : void
      {
         this._dateFormatter.setDateTimeStyles(param1,param2);
      }
      
      public function getCurrentDate() : String
      {
         this._currentDate = new Date();
         return this._dateFormatter.format(this._currentDate);
      }
      
      override public function toString() : String
      {
         return NAME + ", current date: " + this._currentDate + ", date style: " + this._dateStyle + ", time style: " + this._timeStyle;
      }
   }
}

