package com.goodgamestudios.galaxy.view.panels.dailyquest.dailycheckin
{
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   
   public class DailyCheckinCounter
   {
      
      private var mcCheckinCounter:MovieClip;
      
      public function DailyCheckinCounter(param1:MovieClip)
      {
         super();
         this.mcCheckinCounter = param1;
         this.mcCheckinCounter.gotoAndStop(this.mcCheckinCounter.totalFrames);
         this.textFieldManager.setText(this.mcCheckinCounter.txt_counter,"0");
      }
      
      public function playCheckinAnimation(param1:int) : void
      {
         if(this.mcCheckinCounter.txt_counter.text != param1.toString())
         {
            this.mcCheckinCounter.gotoAndPlay(1);
         }
         this.textFieldManager.setText(this.mcCheckinCounter.txt_counter,param1.toString());
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
      
      public function destroy() : void
      {
      }
   }
}

