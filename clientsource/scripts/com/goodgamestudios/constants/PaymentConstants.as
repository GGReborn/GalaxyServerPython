package com.goodgamestudios.constants
{
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   
   public class PaymentConstants
   {
      
      public static const URL_PAYMENT:String = "http://shop.goodgamestudios.com/";
      
      public static const TEST_URL_PAYMENT:String = "http://test.shop.goodgamestudios.com/";
      
      private static const ID_BIG_FARM:int = 15;
      
      private static const ID_GALAXY:int = 14;
      
      private static const ID_EMPIRE:int = 12;
      
      public function PaymentConstants()
      {
         super();
      }
      
      public static function getPaymentURLRequest(param1:String, param2:int, param3:int, param4:int, param5:String, param6:String) : URLRequest
      {
         var _loc7_:URLRequest = null;
         var _loc8_:String = null;
         var _loc9_:URLVariables = new URLVariables();
         _loc9_.lng = param1;
         _loc9_.gId = param2;
         _loc9_.nId = param3;
         _loc9_.key = param5;
         _loc9_.sid = param6;
         if(param4 < 0)
         {
            _loc8_ = TEST_URL_PAYMENT;
            switch(param2)
            {
               case ID_EMPIRE:
                  _loc9_.iId = param4 == -1 ? 250 : 251;
                  break;
               case ID_GALAXY:
                  _loc9_.iId = param4 == -1 ? 250 : 251;
                  break;
               case ID_BIG_FARM:
                  _loc9_.iId = param4 == -1 ? 250 : 251;
                  break;
               default:
                  _loc9_.iId = param4;
            }
         }
         else
         {
            _loc8_ = URL_PAYMENT;
            _loc9_.iId = param4;
         }
         _loc7_ = new URLRequest(_loc8_);
         _loc7_.data = _loc9_;
         _loc7_.method = URLRequestMethod.GET;
         return _loc7_;
      }
      
      public static function getShopURLRequest(param1:String, param2:String) : URLRequest
      {
         var _loc3_:URLRequest = null;
         var _loc4_:String = null;
         var _loc5_:URLVariables = new URLVariables();
         _loc4_ = URL_PAYMENT + param1 + "/" + param2;
         _loc3_ = new URLRequest(_loc4_);
         _loc3_.method = URLRequestMethod.GET;
         return _loc3_;
      }
   }
}

