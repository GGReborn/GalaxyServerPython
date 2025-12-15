package com.goodgamestudios.galaxy.controller
{
   import com.goodgamestudios.basic.controller.BasicSoundController;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class GalaxySoundController extends BasicSoundController
   {
      
      private var soundUseController:GalaxySoundUseController;
      
      private var _effectClasses:Dictionary;
      
      public function GalaxySoundController()
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         super();
         this.soundUseController = new GalaxySoundUseController();
         this.soundUseController.init();
         this._effectClasses = new Dictionary();
         var _loc1_:Array = GalaxyModel.localData.readSoundSettings();
         if(_loc1_)
         {
            _loc2_ = Boolean(_loc1_[0]);
            _loc3_ = Boolean(_loc1_[2]);
            if(_loc2_)
            {
               muteMusic();
            }
            if(_loc3_)
            {
               muteEffects();
            }
         }
      }
      
      override public function playSoundEffectByName(param1:String, param2:int = 1) : SoundChannel
      {
         var dispClass:Class = null;
         var soundEffect:Sound = null;
         var nameString:String = param1;
         var loops:int = param2;
         if(isEffectsMuted)
         {
            return null;
         }
         if(!this._effectClasses[nameString])
         {
            try
            {
               dispClass = getDefinitionByName(nameString) as Class;
               this._effectClasses[nameString] = dispClass;
            }
            catch(e:ReferenceError)
            {
               return null;
            }
         }
         else
         {
            soundEffect = new this._effectClasses[nameString]();
            playSoundEffect(soundEffect,loops);
         }
         return null;
      }
      
      public function destroy() : void
      {
         this.soundUseController.destroy();
      }
   }
}

