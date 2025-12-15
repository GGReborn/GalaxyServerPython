package com.goodgamestudios.galaxy.view.dialogs.building
{
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectOverviewLayer;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyBuildingOverviewLayer extends GalaxyWorldObjectOverviewLayer
   {
      
      public function GalaxyBuildingOverviewLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function addspecificWodPic(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:StringComponent = param1.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc2_.getPreviewClipClassName,infoLayer.assetHolder);
      }
   }
}

