package com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.BasicIngameUIComponent;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import com.gskinner.motion.GTweener;
   import com.gskinner.motion.easing.Sine;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class OuterSpaceSectorObjectRingMenu extends BasicIngameUIComponent
   {
      
      protected var hasAnimation:Boolean = true;
      
      public function OuterSpaceSectorObjectRingMenu(param1:MovieClip)
      {
         super(param1);
         isPermanent = true;
      }
      
      override protected function updateMenuPosition() : void
      {
         var _loc1_:Rectangle = this.worldMapTarget.disp.getBounds(null);
         var _loc2_:Point = new Point(this.worldMapTarget.disp.x + _loc1_.x + _loc1_.width / 2,this.worldMapTarget.disp.y + _loc1_.y + _loc1_.height / 2);
         var _loc3_:Point = new Point(this.worldMapTarget.basicObjectVO.parentSector.x * Constants_Outerspace.SECTOR_SIZE_X,this.worldMapTarget.basicObjectVO.parentSector.y * Constants_Outerspace.SECTOR_SIZE_Y);
         var _loc4_:Point = new Point(_loc2_.x + _loc3_.x,_loc2_.y + _loc3_.y);
         var _loc5_:Point = new Point(this.worldLayer.x,this.worldLayer.y);
         var _loc6_:Point = new Point(_loc4_.x + _loc5_.x,_loc4_.y + _loc5_.y);
         disp.x = _loc6_.x;
         disp.y = _loc6_.y;
      }
      
      override protected function get worldLayer() : Sprite
      {
         if(layoutManager && layoutManager.outerSpaceSectorScreen && layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap && Boolean(layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.mapLayer))
         {
            return layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.mapLayer;
         }
         return null;
      }
      
      public function get worldMapTarget() : InteractiveOuterSpaceObject
      {
         return _target as InteractiveOuterSpaceObject;
      }
      
      public function get worldMapTargetVO() : IOuterSpaceObjectVO
      {
         return (_target as InteractiveOuterSpaceObject).interactiveOuterSpaceObjectVO;
      }
      
      override public function set target(param1:IIngameUICapable) : void
      {
         if(_target)
         {
            _target.hasRingMenu = false;
         }
         if(param1 == null)
         {
            this.hide();
            _target.hasRingMenu = false;
            return;
         }
         if(_target == param1)
         {
            return;
         }
         _target = param1;
         _target.hasRingMenu = true;
         this.updateMenuPosition();
         this.initComponent();
         if(this.hasAnimation)
         {
            this.ringDisp.bg.rotationZ = -20;
            this.ringDisp.alpha = this.ringDisp.scaleX = this.ringDisp.scaleY = 0.7;
            GTweener.removeTweens(this.ringDisp.bg);
            GTweener.removeTweens(this.ringDisp);
            GTweener.to(this.ringDisp,0.2,{
               "alpha":1,
               "scaleX":1,
               "scaleY":1
            });
            GTweener.to(this.ringDisp.bg,0.1,{"rotationZ":0},{
               "delay":0.2,
               "ease":Sine.easeIn
            });
         }
         this.show();
      }
      
      override public function show() : void
      {
         if(_target)
         {
            _target.hasRingMenu = true;
         }
         this.updateMenuPosition();
         super.show();
      }
      
      override public function hide() : void
      {
         if(_target)
         {
            _target.hasRingMenu = false;
         }
         super.hide();
      }
      
      protected function get ringDisp() : MovieClip
      {
         return disp as MovieClip;
      }
      
      override protected function initComponent() : void
      {
         super.initComponent();
         this.ringDisp.mouseEnabled = false;
      }
   }
}

