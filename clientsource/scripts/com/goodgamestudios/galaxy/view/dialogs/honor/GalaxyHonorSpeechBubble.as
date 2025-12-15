package com.goodgamestudios.galaxy.view.dialogs.honor
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class GalaxyHonorSpeechBubble
   {
      
      private var _disp:MovieClip;
      
      private const BG_TEXT_HEIGHT_DIST:Number = 9;
      
      public function GalaxyHonorSpeechBubble(param1:MovieClip)
      {
         super();
         this._disp = param1;
      }
      
      public function setText(param1:String) : void
      {
         this.textFieldManager.saveAndSetText(this.spechBubble.txt_copy,param1);
         (this.spechBubble.txt_copy as TextField).autoSize = TextFieldAutoSize.LEFT;
         this.setHeight();
      }
      
      private function setHeight() : void
      {
         this.spechBubble.bg.height = this.spechBubble.txt_copy.height + this.BG_TEXT_HEIGHT_DIST;
         this.spechBubble.txt_copy.y = -this.spechBubble.txt_copy.height;
      }
      
      private function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      private function get spechBubble() : MovieClip
      {
         return this._disp as MovieClip;
      }
   }
}

