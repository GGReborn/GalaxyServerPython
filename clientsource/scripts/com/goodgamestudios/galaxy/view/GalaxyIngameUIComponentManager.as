package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.view.FlashUIComponent;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.BasicIngameUIComponent;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.InfoTooltipBuilding;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.InfoTooltipHQBuilding;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.iso.RingMenuBuilding;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace.OuterSpaceSectorObjectInfoMenu;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace.OuterSpaceSectorObjectInfoTooltip;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class GalaxyIngameUIComponentManager
   {
      
      private var ingameUIComponents:Dictionary;
      
      private var ingameUIComponentLayer:Sprite;
      
      private var showTimer:Timer;
      
      private var showTimerDelay:int = 200;
      
      private var currentIngameUIComponent:BasicIngameUIComponent;
      
      public function GalaxyIngameUIComponentManager(param1:Sprite)
      {
         super();
         this.ingameUIComponentLayer = param1;
      }
      
      public function showIngameUIComponent(param1:String, param2:IIngameUICapable, param3:Boolean = false) : void
      {
         if(!this.ingameUIComponents)
         {
            this.ingameUIComponents = new Dictionary();
         }
         if(this.ingameUIComponents[param1])
         {
            this.currentIngameUIComponent = this.ingameUIComponents[param1] as BasicIngameUIComponent;
         }
         else
         {
            this.currentIngameUIComponent = this.createFlashComponent(param1) as BasicIngameUIComponent;
            this.ingameUIComponents[param1] = this.currentIngameUIComponent;
            this.ingameUIComponentLayer.addChild(this.currentIngameUIComponent.disp);
            this.layoutManager.addAnimFlashUIComponent(this.currentIngameUIComponent);
         }
         if(this.currentIngameUIComponent.isPermanent && !this.currentIngameUIComponent.isVisible())
         {
            this.hideAllIngameUIComponents();
         }
         else
         {
            this.hideAllNonPermanentUIComponents();
         }
         this.currentIngameUIComponent.target = param2;
         if(param3)
         {
            this.stopShowTimer();
            this.showTimer = new Timer(this.showTimerDelay);
            this.showTimer.addEventListener(TimerEvent.TIMER,this.onShowTimerComplete);
            this.showTimer.start();
         }
         else
         {
            this.currentIngameUIComponent.show();
         }
      }
      
      public function disableMouseInteraction() : void
      {
         this.ingameUIComponentLayer.mouseChildren = this.ingameUIComponentLayer.mouseEnabled = false;
      }
      
      public function enableMouseInteraction() : void
      {
         this.ingameUIComponentLayer.mouseChildren = this.ingameUIComponentLayer.mouseEnabled = true;
      }
      
      private function onShowTimerComplete(param1:TimerEvent) : void
      {
         this.stopShowTimer();
         this.currentIngameUIComponent.show();
      }
      
      public function hideAllNonPermanentUIComponents() : void
      {
         var _loc1_:BasicIngameUIComponent = null;
         this.stopShowTimer();
         this.layoutManager.tooltipManager.hide();
         for each(_loc1_ in this.ingameUIComponents)
         {
            if(!_loc1_.isPermanent)
            {
               _loc1_.hide();
            }
         }
      }
      
      public function hideIngameUIComponent(param1:String) : void
      {
         var _loc2_:BasicIngameUIComponent = null;
         this.stopShowTimer();
         if(Boolean(this.ingameUIComponents) && Boolean(this.ingameUIComponents[param1]))
         {
            _loc2_ = this.ingameUIComponents[param1];
            _loc2_.hide();
         }
      }
      
      public function hideAllIngameUIComponents() : void
      {
         var _loc1_:BasicIngameUIComponent = null;
         this.stopShowTimer();
         this.layoutManager.tooltipManager.hide();
         for each(_loc1_ in this.ingameUIComponents)
         {
            if(_loc1_.isVisible())
            {
               _loc1_.hide();
            }
         }
      }
      
      public function removeAllIngameUIComponents() : void
      {
         var _loc1_:BasicIngameUIComponent = null;
         this.stopShowTimer();
         for each(_loc1_ in this.ingameUIComponents)
         {
            _loc1_.hide();
            _loc1_.destroy();
            this.ingameUIComponentLayer.removeChild(_loc1_.disp);
            this.layoutManager.removeAnimFlashUIComponent(_loc1_);
            _loc1_ = null;
         }
         this.ingameUIComponents = null;
      }
      
      private function stopShowTimer() : void
      {
         if(this.showTimer)
         {
            this.showTimer.stop();
            this.showTimer = null;
         }
      }
      
      private function createFlashComponent(param1:String) : FlashUIComponent
      {
         switch(param1)
         {
            case RingMenuBuilding.NAME:
               return new RingMenuBuilding(new RingMenu_Building());
            case InfoTooltipBuilding.NAME:
               return new InfoTooltipBuilding(new InfoTooltip_Building());
            case InfoTooltipHQBuilding.NAME:
               return new InfoTooltipHQBuilding(new InfoTooltip_HQBuilding());
            case OuterSpaceSectorObjectInfoMenu.NAME:
               return new OuterSpaceSectorObjectInfoMenu(new InfoMenu_SectorObject());
            case OuterSpaceSectorObjectInfoTooltip.NAME:
               return new OuterSpaceSectorObjectInfoTooltip(new InfoTooltip_SectorObject());
            default:
               throw Error("Unknown component: " + param1);
         }
      }
      
      protected function get layoutManager() : GalaxyLayoutManager
      {
         return GalaxyLayoutManager.getInstance();
      }
      
      public function destroy() : void
      {
      }
   }
}

