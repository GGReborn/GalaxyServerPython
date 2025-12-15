package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.view.panels.BasicPanel;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.IGalaxyIconPanelWithDynamicPositionInTopHud;
   import com.goodgamestudios.misc.VectorSortHelper;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   
   public class GalaxyPanelManager
   {
      
      private var panelsWithDynamicPositionInTopHud:Vector.<IGalaxyIconPanelWithDynamicPositionInTopHud>;
      
      private var panelLayer:Sprite;
      
      public function GalaxyPanelManager(param1:Sprite)
      {
         super();
         this.panelLayer = param1;
         this.init();
      }
      
      public function init() : void
      {
         var _loc1_:int = 0;
         var _loc2_:IGalaxyIconPanelWithDynamicPositionInTopHud = null;
         if(this.panelsWithDynamicPositionInTopHud)
         {
            _loc1_ = 0;
            while(_loc1_ < this.panelsWithDynamicPositionInTopHud.length)
            {
               _loc2_ = this.panelsWithDynamicPositionInTopHud[_loc1_];
               _loc1_++;
            }
         }
         this.panelsWithDynamicPositionInTopHud = new Vector.<IGalaxyIconPanelWithDynamicPositionInTopHud>();
      }
      
      public function addPanelWithDynamicPositionInTopHud(param1:BasicPanel) : void
      {
         if(param1 is IGalaxyIconPanelWithDynamicPositionInTopHud)
         {
            if(this.panelsWithDynamicPositionInTopHud.indexOf(param1) == -1)
            {
               this.panelsWithDynamicPositionInTopHud.push(param1 as IGalaxyIconPanelWithDynamicPositionInTopHud);
            }
            this.setPositionOfDynamicPanelsInTopHud();
         }
      }
      
      public function removePanelWithDynamicPositionInTopHud(param1:BasicPanel) : void
      {
         var _loc2_:int = 0;
         if(param1 is IGalaxyIconPanelWithDynamicPositionInTopHud)
         {
            _loc2_ = 0;
            while(_loc2_ < this.panelsWithDynamicPositionInTopHud.length)
            {
               if(param1 == this.panelsWithDynamicPositionInTopHud[_loc2_])
               {
                  this.panelsWithDynamicPositionInTopHud.splice(_loc2_,1);
               }
               _loc2_++;
            }
            this.setPositionOfDynamicPanelsInTopHud();
         }
      }
      
      private function setPositionOfDynamicPanelsInTopHud() : void
      {
         var _loc6_:IGalaxyIconPanelWithDynamicPositionInTopHud = null;
         var _loc1_:int = int(this.panelsWithDynamicPositionInTopHud.length);
         VectorSortHelper.sort(this.panelsWithDynamicPositionInTopHud,this.sortPanelsWithDynamicPositionInTopHud);
         var _loc2_:int = 84;
         var _loc3_:int = _loc1_ * _loc2_;
         var _loc4_:Number = -_loc3_ / 2;
         var _loc5_:int = 0;
         while(_loc5_ < this.panelsWithDynamicPositionInTopHud.length)
         {
            _loc6_ = this.panelsWithDynamicPositionInTopHud[_loc5_];
            _loc6_.offsetX = _loc4_ + _loc2_ / 2 + _loc2_ * _loc5_;
            _loc6_.updatePosition();
            _loc5_++;
         }
      }
      
      private function sortPanelsWithDynamicPositionInTopHud(param1:IGalaxyIconPanelWithDynamicPositionInTopHud, param2:IGalaxyIconPanelWithDynamicPositionInTopHud) : Number
      {
         if(param1.priority > param2.priority)
         {
            return 1;
         }
         if(param1.priority < param2.priority)
         {
            return -1;
         }
         return 0;
      }
      
      public function sortPanels(param1:Dictionary) : void
      {
         var _loc3_:GalaxyPanel = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Vector.<GalaxyPanel> = new Vector.<GalaxyPanel>();
         for each(_loc3_ in param1)
         {
            if(_loc3_.disp.parent == this.panelLayer)
            {
               _loc2_.push(_loc3_);
            }
         }
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length - 1)
         {
            _loc6_ = _loc4_ + 1;
            while(_loc6_ < _loc2_.length)
            {
               if(_loc2_[_loc4_].index > _loc2_[_loc6_].index)
               {
                  _loc3_ = _loc2_[_loc4_] as GalaxyPanel;
                  _loc2_[_loc4_] = _loc2_[_loc6_];
                  _loc2_[_loc6_] = _loc3_;
               }
               _loc6_++;
            }
            _loc4_++;
         }
         var _loc5_:uint = 0;
         while(_loc5_ < _loc2_.length)
         {
            this.panelLayer.setChildIndex(_loc2_[_loc5_].disp,_loc5_);
            _loc5_++;
         }
      }
   }
}

