package com.goodgamestudios.textfield.textfield.html
{
   public class HTMLLinkFormatsVO
   {
      
      public var linkHoverFormat:HTMLLinkFormatVO;
      
      public var linkActiveFormat:HTMLLinkFormatVO;
      
      public var linkNormalFormat:HTMLLinkFormatVO;
      
      public function HTMLLinkFormatsVO(param1:HTMLLinkFormatVO, param2:HTMLLinkFormatVO, param3:HTMLLinkFormatVO)
      {
         super();
         this.linkHoverFormat = param1;
         this.linkActiveFormat = param2;
         this.linkNormalFormat = param3;
      }
   }
}

