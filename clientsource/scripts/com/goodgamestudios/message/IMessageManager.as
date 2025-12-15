package com.goodgamestudios.message
{
   public interface IMessageManager
   {
      
      function subscripeToManager(param1:String, param2:Function) : void;
      
      function unsubscripeFromManager(param1:String, param2:Function) : void;
      
      function notifyFunctions(param1:String, param2:Array) : void;
   }
}

