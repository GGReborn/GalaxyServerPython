package com.goodgamestudios.galaxy.view.panels.login.components
{
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import com.goodgamestudios.textfield.textfield.html.HTMLLinkFormatVO;
   import com.goodgamestudios.textfield.textfield.html.HTMLLinkFormatsVO;
   import com.goodgamestudios.textfield.textfield.html.HTMLTextVO;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   import flashx.textLayout.formats.TextAlign;
   import flashx.textLayout.formats.TextDecoration;
   
   public class LinkComponent
   {
      
      private var _disp:MovieClip;
      
      private var _textId:String;
      
      private var _navigateURL:String;
      
      private var _txtLabel:IBasicGGSTextField;
      
      private const DEFAULT_LINK_COLOR:uint = 210322;
      
      public function LinkComponent(param1:MovieClip, param2:String, param3:String)
      {
         super();
         this._disp = param1;
         this._textId = param2;
         this._navigateURL = param3;
         this._disp.addEventListener(MouseEvent.ROLL_OVER,this.onOverAGB);
         this._disp.addEventListener(MouseEvent.ROLL_OUT,this.onOutAGB);
         this.build();
      }
      
      public function update(param1:String = null) : void
      {
         if(param1)
         {
            this._navigateURL = param1;
         }
      }
      
      private function build() : void
      {
         var _loc1_:Object = TextField(this._disp.txt_desc).defaultTextFormat.color;
         this._disp.txt_desc.multiline = false;
         this._disp.txt_desc.wordWrap = false;
         this._disp.txt_desc.defaultTextFormat.align = TextAlign.LEFT;
         var _loc2_:HTMLTextVO = new HTMLTextVO();
         _loc2_.addLocalizationVO(new LocalizationVO(this._textId));
         var _loc3_:HTMLLinkFormatVO = new HTMLLinkFormatVO(_loc1_,TextDecoration.UNDERLINE);
         var _loc4_:HTMLLinkFormatVO = new HTMLLinkFormatVO(_loc1_,TextDecoration.UNDERLINE);
         var _loc5_:HTMLLinkFormatVO = new HTMLLinkFormatVO(this.DEFAULT_LINK_COLOR,TextDecoration.UNDERLINE);
         _loc2_.linkFormats = new HTMLLinkFormatsVO(_loc3_,_loc4_,_loc5_);
         this._txtLabel = GoodgameTextFieldManager.getInstance().registerTextField(this._disp.txt_desc,_loc2_);
         this._txtLabel.htmlLinkClick.add(this.onClick);
      }
      
      public function dispose() : void
      {
         GoodgameTextFieldManager.getInstance().unregisterTextField(this._disp.txt_desc);
         this._txtLabel.htmlLinkClick.removeAll();
         this._txtLabel = null;
         this._disp.removeEventListener(MouseEvent.ROLL_OVER,this.onOverAGB);
         this._disp.removeEventListener(MouseEvent.ROLL_OUT,this.onOutAGB);
         this._disp = null;
      }
      
      protected function onClick(param1:IBasicGGSTextField, param2:String) : void
      {
         var urlRequest:URLRequest = null;
         var tf:IBasicGGSTextField = param1;
         var linkId:String = param2;
         try
         {
            urlRequest = new URLRequest(this._navigateURL);
            navigateToURL(urlRequest,"goodgamestudios");
         }
         catch(e:Error)
         {
         }
      }
      
      private function onOverAGB(param1:MouseEvent) : void
      {
      }
      
      private function onOutAGB(param1:MouseEvent) : void
      {
      }
      
      protected function get layoutManager() : BasicLayoutManager
      {
         return BasicLayoutManager.getInstance();
      }
   }
}

