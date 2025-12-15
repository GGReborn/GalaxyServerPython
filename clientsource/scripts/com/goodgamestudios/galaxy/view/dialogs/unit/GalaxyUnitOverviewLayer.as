package com.goodgamestudios.galaxy.view.dialogs.unit
{
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectOverviewLayer;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import flash.display.DisplayObject;
   
   public class GalaxyUnitOverviewLayer extends GalaxyWorldObjectOverviewLayer
   {
      
      public function GalaxyUnitOverviewLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function addspecificWodPic(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:* = param1.name + "_" + param1.type + "_Preview";
         WodPicHelper.addWodPicWithClassName(_loc2_,infoLayer.assetHolder);
      }
   }
}

