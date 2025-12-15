package com.goodgamestudios.galaxy.model.components.message
{
   public class MessageVO
   {
      
      public var msgId:int;
      
      public var msgType:int;
      
      public var fromPlayerId:int;
      
      public var fromPlayerName:String;
      
      public var toPlayerName:String;
      
      public var toPlayerId:int;
      
      public var secondSinceSend:int;
      
      public var sendTime:String;
      
      public var sendDate:String;
      
      public var read:Boolean;
      
      public var msgText:String;
      
      public var msgSubject:String;
      
      public var msgLocation:int;
      
      public function MessageVO()
      {
         super();
      }
   }
}

