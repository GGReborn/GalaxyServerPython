package com.goodgamestudios.galaxy.world.objects.drop
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.galaxy.view.helper.BitmapClipLoaderHelper;
   import com.goodgamestudios.galaxy.world.vo.drop.BasicDropVO;
   import com.goodgamestudios.isocore.VisualElement;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.getTimer;
   
   public class BasicDrop extends VisualElement
   {
      
      public function BasicDrop()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         disp = new Sprite();
         disp.mouseChildren = false;
         disp.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         this.createDisp();
         disp.cacheAsBitmap = false;
         isMutable = true;
      }
      
      protected function createDisp() : void
      {
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("DropAssets");
         var _loc2_:String = "Drop_" + this.dropVO.dropWodId;
         BitmapClipLoaderHelper.loadBitmap(disp,_loc1_,_loc2_,false);
         this.startTweenWeaponEffect();
      }
      
      protected function startTweenWeaponEffect() : void
      {
         var _loc1_:Number = 0.5;
         GTweener.to(this.disp,_loc1_,{"alpha":1});
      }
      
      override public function remove() : void
      {
         GTweener.removeTweens(this.disp);
         disp.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         super.remove();
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         GTweener.removeTweens(this.disp);
         GTweener.to(this.disp,1,{
            "alpha":0,
            "y":disp.y - 100
         },{"onComplete":this.onTweenComplete});
      }
      
      protected function onTweenComplete(param1:GTween) : void
      {
         die(getTimer());
      }
      
      override public function get initialX() : Number
      {
         return this.dropVO.x;
      }
      
      override public function get initialY() : Number
      {
         return this.dropVO.y;
      }
      
      private function get dropVO() : BasicDropVO
      {
         return vo as BasicDropVO;
      }
   }
}

