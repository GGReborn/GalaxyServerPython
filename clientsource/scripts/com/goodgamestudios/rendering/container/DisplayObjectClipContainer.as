package com.goodgamestudios.rendering.container
{
   import com.goodgamestudios.rendering.clip.IGoodgameClip;
   import com.goodgamestudios.rendering.components.ClipSizeComponent;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   
   public class DisplayObjectClipContainer extends Sprite implements IClipContainer
   {
      
      private var itemDict:Dictionary;
      
      private var _clipSizeComponent:ClipSizeComponent;
      
      public function DisplayObjectClipContainer()
      {
         super();
         this.itemDict = new Dictionary();
         mouseChildren = false;
      }
      
      public function addItem(param1:IGoodgameClip, param2:int = 2147483647) : void
      {
         this.itemDict[param1] = param1;
         addChild(param1.asDisplayObject());
      }
      
      public function isHit(param1:int, param2:int) : Boolean
      {
         return false;
      }
      
      public function removeItem(param1:IGoodgameClip) : void
      {
         if(!this.itemDict)
         {
            return;
         }
         if(param1)
         {
            param1.dispose();
            if(param1.asDisplayObject().parent == this)
            {
               removeChild(param1.asDisplayObject());
            }
         }
         delete this.itemDict[param1];
      }
      
      public function removeAllItems() : void
      {
         var _loc1_:IGoodgameClip = null;
         for each(_loc1_ in this.itemDict)
         {
            this.removeItem(_loc1_);
         }
      }
      
      public function dispose() : void
      {
         if(this._clipSizeComponent)
         {
            this._clipSizeComponent.destroy();
         }
         this.removeAllItems();
         this.itemDict = null;
      }
      
      public function asDisplayObject() : DisplayObject
      {
         return this;
      }
      
      public function set clipSizeComponent(param1:ClipSizeComponent) : void
      {
         this._clipSizeComponent = param1;
      }
      
      public function get clipSizeComponent() : ClipSizeComponent
      {
         return this._clipSizeComponent;
      }
   }
}

