package com.goodgamestudios.galaxy.view.dialogs.ingamehelp
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import flash.display.MovieClip;
   import flash.events.TextEvent;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   
   public class GalaxyHelpSite extends MovieClip
   {
      
      private var style:StyleSheet = new StyleSheet();
      
      private var link:Object = new Object();
      
      private var _switchFunction:Function;
      
      private var helpSiteMC:HelpSiteMC;
      
      public function GalaxyHelpSite()
      {
         super();
         this.helpSiteMC = new HelpSiteMC();
         addChild(this.helpSiteMC);
         var _loc1_:Object = new Object();
         _loc1_.textDecoration = "underline";
         var _loc2_:Object = new Object();
         _loc2_.textDecoration = "underline";
         this.link.color = "#033592";
         this.style.setStyle("a:hover",_loc1_);
         this.style.setStyle("a:active",_loc2_);
         this.style.setStyle("a:link",this.link);
         this.helpSiteMC.txt_desc.styleSheet = this.style;
      }
      
      public function setup(param1:Function) : void
      {
         this._switchFunction = param1;
      }
      
      public function createText(param1:String) : void
      {
         var _loc2_:Array = param1.split("<");
         var _loc3_:Boolean = false;
         var _loc4_:* = "<p>";
         var _loc5_:uint = 0;
         while(_loc5_ < _loc2_.length)
         {
            if(_loc3_)
            {
               _loc4_ += this.createLinkElement(_loc2_[_loc5_]);
               _loc3_ = false;
            }
            else
            {
               _loc4_ += String(_loc2_[_loc5_]);
               _loc3_ = true;
            }
            _loc5_++;
         }
         _loc4_ += "</p>";
         GoodgameTextFieldManager.getInstance().setText(this.helpSiteMC.txt_desc,_loc4_);
         this.helpSiteMC.txt_desc.htmlText = _loc4_;
         this.helpSiteMC.txt_desc.height = this.helpSiteMC.txt_desc.textHeight + 5;
         this.helpSiteMC.txt_desc.addEventListener(TextEvent.LINK,this.onHyperLinkEvent);
      }
      
      public function removeText() : void
      {
         this.helpSiteMC.txt_desc.removeEventListener(TextEvent.LINK,this.onHyperLinkEvent);
      }
      
      public function get textField() : TextField
      {
         return this.helpSiteMC.txt_desc;
      }
      
      private function createLinkElement(param1:String) : String
      {
         var _loc3_:uint = 0;
         var _loc2_:String = "";
         while(_loc3_ < param1.length)
         {
            if(isNaN(Number(param1.substr(_loc3_,1))))
            {
               break;
            }
            _loc2_ += param1.substr(_loc3_,1);
            _loc3_++;
         }
         var _loc4_:String = param1.substr(_loc2_.length);
         return "<a href=\"event:" + _loc2_ + "\">" + _loc4_ + "</a>";
      }
      
      private function onHyperLinkEvent(param1:TextEvent) : void
      {
         this._switchFunction(param1.text);
      }
   }
}

