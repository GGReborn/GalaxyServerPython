package com.goodgamestudios.galaxy.view.ingameuicomponents.outerspace
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.outerspace.objects.InteractiveOuterSpaceObject;
   import com.goodgamestudios.galaxy.outerspace.vo.IOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.outerspace.vo.InteractiveOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.view.ingameuicomponents.BasicIngameUIComponent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class OuterSpaceSectorObjectInfoTooltip extends BasicIngameUIComponent
   {
      
      public static const NAME:String = "OuterSpaceSectorObjectInfoTooltip";
      
      public function OuterSpaceSectorObjectInfoTooltip(param1:MovieClip)
      {
         super(param1);
      }
      
      override protected function updateMenuPosition() : void
      {
         var _loc1_:Point = new Point(this.worldMapTarget.basicObjectVO.parentSector.x,this.worldMapTarget.basicObjectVO.parentSector.y);
         var _loc2_:Point = new Point(this.worldMapTarget.disp.x + Constants_Outerspace.POSITION_TILE_SIZE_X / 2 + _loc1_.x,this.worldMapTarget.disp.y + Constants_Outerspace.POSITION_TILE_SIZE_Y / 2 + _loc1_.y);
         var _loc3_:Point = this.worldLayer.localToGlobal(_loc2_);
         disp.x = _loc3_.x - 70;
         disp.y = _loc3_.y;
      }
      
      override protected function initComponent() : void
      {
         var _loc1_:int = 0;
         this.infoToolTip.mouseChildren = false;
         this.infoToolTip.mouseEnabled = false;
         switch(this.worldMapTargetVO.objectType)
         {
            case BaseType.PVP:
               if(this.worldMapTargetVO.ownerInfo.playerName == "")
               {
                  if(this.worldMapTargetVO.isOwnMapobject)
                  {
                     textfieldManager.saveAndSetText(this.infoToolTip.txt_type,Constants_XML_Ids.TUTORIAL_COPY_BASENAME_DEFAULT);
                  }
                  else
                  {
                     textfieldManager.setText(this.infoToolTip.txt_type,this.worldMapTargetVO.stationNameString);
                  }
               }
               else
               {
                  textfieldManager.setText(this.infoToolTip.txt_type,this.worldMapTargetVO.ownerInfo.playerName,false);
               }
               _loc1_ = this.worldMapTargetVO.ownerInfo.playerLevel;
               textfieldManager.saveAndSetText(this.infoToolTip.txt_level,Constants_XML_Ids.SECTORMAP_TT_LEVEL,[_loc1_]);
               textfieldManager.setText(this.infoToolTip.txt_copy,this.worldMapTargetVO.ownerInfo.allianceName,false);
               break;
            case BaseType.PVE:
               _loc1_ = (this.worldMapTargetVO as InteractiveOuterSpaceObjectVO).ownerLevel;
               textfieldManager.setText(this.infoToolTip.txt_type,this.worldMapTargetVO.stationNameString);
               textfieldManager.saveAndSetText(this.infoToolTip.txt_level,Constants_XML_Ids.SECTORMAP_TT_LEVEL,[_loc1_]);
               textfieldManager.saveAndSetText(this.infoToolTip.txt_copy,Constants_XML_Ids.NAMES_PVE_BASE);
         }
      }
      
      override public function show() : void
      {
         super.show();
         layoutManager.ingameUIComponentManager.disableMouseInteraction();
      }
      
      override public function hide() : void
      {
         layoutManager.ingameUIComponentManager.enableMouseInteraction();
         super.hide();
      }
      
      override protected function get worldLayer() : Sprite
      {
         return layoutManager.outerSpaceSectorScreen.outerSpaceSectorMap.mapLayer;
      }
      
      protected function get infoToolTip() : InfoTooltip_SectorObject
      {
         return disp as InfoTooltip_SectorObject;
      }
      
      public function get worldMapTarget() : InteractiveOuterSpaceObject
      {
         return _target as InteractiveOuterSpaceObject;
      }
      
      public function get worldMapTargetVO() : IOuterSpaceObjectVO
      {
         return (_target as InteractiveOuterSpaceObject).interactiveOuterSpaceObjectVO;
      }
   }
}

