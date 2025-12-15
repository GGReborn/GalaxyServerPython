package com.goodgamestudios.basic.controller.commands
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.controller.BasicSmartfoxConstants;
   import com.goodgamestudios.basic.event.BasicPaymentEvent;
   
   public class NCHCommand extends BasicCommand
   {
      
      public function NCHCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return BasicSmartfoxConstants.S2C_NEW_CASH_HASH;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         if(param1 == 0)
         {
            if(param2.length == 2)
            {
               param2.shift();
            }
            BasicController.getInstance().paymentHash = String(param2.shift());
            BasicController.getInstance().dispatchEvent(new BasicPaymentEvent(BasicPaymentEvent.PAYMENT_HASH_CHANGED));
            return true;
         }
         return false;
      }
   }
}

