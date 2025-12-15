package com.goodgamestudios.galaxy.controller
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class GalaxySoundUseController
   {
      
      public static const THEME_MUSIC:String = "theme_music.mp3";
      
      public static const BATTLE_MUSIC:String = "battle_music.mp3";
      
      public function GalaxySoundUseController()
      {
         super();
      }
      
      public function init() : void
      {
         this.addListeners();
      }
      
      private function addListeners() : void
      {
         GalaxyModel.battleData.battleStartSignal.add(this.onBattleStart);
         GalaxyModel.stationData.joinStationSignal.add(this.onJoinStation);
      }
      
      private function removeListeners() : void
      {
         GalaxyModel.battleData.battleStartSignal.remove(this.onBattleStart);
         GalaxyModel.stationData.joinStationSignal.remove(this.onJoinStation);
      }
      
      private function onJoinStation() : void
      {
         this.soundController.playMusic(THEME_MUSIC,int.MAX_VALUE);
         this.soundController.setMusicVolume(0.3);
      }
      
      private function onBattleStart() : void
      {
         this.soundController.playMusic(BATTLE_MUSIC,int.MAX_VALUE);
         this.soundController.setMusicVolume(0.3);
      }
      
      private function get soundController() : GalaxySoundController
      {
         return BasicController.getInstance().soundController as GalaxySoundController;
      }
      
      public function destroy() : void
      {
         this.removeListeners();
         this.soundController.stopMusic();
      }
   }
}

