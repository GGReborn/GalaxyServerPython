package com.goodgamestudios.galaxy.world.battleSystem
{
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.PixelSnapping;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class GalaxyBattleEffectManager
   {
      
      protected static var _effectBitmaps:Dictionary;
      
      public function GalaxyBattleEffectManager()
      {
         super();
      }
      
      public function createEffectVO(param1:String) : GalaxyWorldObjectVO
      {
         return null;
      }
      
      public function getEffectBitmap(param1:String) : Bitmap
      {
         if(!_effectBitmaps)
         {
            _effectBitmaps = new Dictionary();
         }
         if(!_effectBitmaps[param1])
         {
            this.createEffectBitmap(param1);
         }
         var _loc2_:Bitmap = new Bitmap(_effectBitmaps[param1] as BitmapData,PixelSnapping.AUTO,true);
         _loc2_.scaleX = _loc2_.scaleY = 1;
         return _loc2_;
      }
      
      private function createEffectBitmap(param1:String) : void
      {
         var vectorMCHolder:MovieClip;
         var vectorMC:MovieClip;
         var bmpd:BitmapData;
         var dispClass:Class = null;
         var visClassName:String = param1;
         try
         {
            dispClass = getDefinitionByName(visClassName) as Class;
         }
         catch(e:ReferenceError)
         {
            return;
         }
         vectorMCHolder = new MovieClip();
         vectorMC = new dispClass();
         vectorMCHolder.addChild(vectorMC);
         vectorMC.scaleX = vectorMC.scaleY = 1;
         vectorMC.x = vectorMC.width / 2;
         vectorMC.y = vectorMC.height / 2;
         bmpd = new BitmapData(vectorMCHolder.width * 1.2,vectorMCHolder.height * 1.2,true,0);
         bmpd.draw(vectorMCHolder,null,null,null,null,true);
         _effectBitmaps[visClassName] = bmpd;
      }
   }
}

