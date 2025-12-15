package com.goodgamestudios.galaxy.view.dialogs.properties
{
   import com.goodgamestudios.basic.view.BasicProperties;
   
   public class GalaxySendMessageDialogProperties extends BasicProperties
   {
      
      public var receiverName:String;
      
      public var subjectText:String;
      
      public function GalaxySendMessageDialogProperties(param1:String, param2:String = null)
      {
         this.receiverName = param1;
         this.subjectText = param2;
         super();
      }
   }
}

