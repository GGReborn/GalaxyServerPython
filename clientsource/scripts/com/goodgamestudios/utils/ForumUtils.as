package com.goodgamestudios.utils
{
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class ForumUtils
   {
      
      public static const URL_FORUM:String = "http://links.goodgamestudios.com/forum/";
      
      public function ForumUtils()
      {
         super();
      }
      
      public static function navigateToForum(param1:String, param2:String, param3:String) : void
      {
         var url:String = null;
         var urlRequest:URLRequest = null;
         var hash:String = param1;
         var websiteId:String = param2;
         var referrer:String = param3;
         try
         {
            url = URL_FORUM + hash + createPartnerForumSuffix(websiteId,referrer);
            urlRequest = new URLRequest(url);
            navigateToURL(urlRequest,"_blank");
         }
         catch(e:Error)
         {
         }
      }
      
      public static function navigateToSubForumID(param1:String, param2:int, param3:String, param4:String) : void
      {
         var url:String = null;
         var urlRequest:URLRequest = null;
         var hash:String = param1;
         var forumID:int = param2;
         var websiteId:String = param3;
         var referrer:String = param4;
         try
         {
            url = URL_FORUM + hash + "/" + forumID + "/0" + createPartnerForumSuffix(websiteId,referrer);
            urlRequest = new URLRequest(url);
            navigateToURL(urlRequest,"_blank");
         }
         catch(e:Error)
         {
         }
      }
      
      public static function navigateToThreadID(param1:String, param2:int, param3:String, param4:String) : void
      {
         var url:String = null;
         var urlRequest:URLRequest = null;
         var hash:String = param1;
         var threadID:int = param2;
         var websiteId:String = param3;
         var referrer:String = param4;
         try
         {
            url = URL_FORUM + hash + "/0/" + threadID + createPartnerForumSuffix(websiteId,referrer);
            urlRequest = new URLRequest(url);
            navigateToURL(urlRequest,"_blank");
         }
         catch(e:Error)
         {
         }
      }
      
      private static function createPartnerForumSuffix(param1:String, param2:String) : String
      {
         var _loc3_:String = "";
         if(int(param1) > 0)
         {
            _loc3_ = "?w=" + param1;
         }
         else if(param2 != "" && param2 != "localhost")
         {
            _loc3_ = "?r=" + param2;
         }
         return _loc3_;
      }
   }
}

