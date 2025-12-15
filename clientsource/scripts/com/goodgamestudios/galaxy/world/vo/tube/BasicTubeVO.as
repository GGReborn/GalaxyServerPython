package com.goodgamestudios.galaxy.world.vo.tube
{
   import com.goodgamestudios.galaxy.constants.enums.bools.UseAdditionalPremiumEnum;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   
   public class BasicTubeVO extends GalaxyWorldObjectVO
   {
      
      public static var END:String = "End";
      
      public static var WITHOUT_CONNECTION:String = "Without_Connection";
      
      public static var WITH_CONNECTION_TO_LEFT:String = "With_Connection_To_Left";
      
      public static var WITH_CONNECTION_TO_RIGHT:String = "With_Connection_To_Right";
      
      public static var WITH_CONNECTION_TO_BOTH_SIDES:String = "With_Connection_To_Both_Sides";
      
      public static const POSITION_TOP:String = "TOP";
      
      public static const POSITION_LEFT:String = "LEFT";
      
      public static const POSITION_RIGHT:String = "RIGHT";
      
      public static const POSITION_BOTTOM:String = "BOTTOM";
      
      public static const PREVIEW_ID_SMALL:int = 202;
      
      public static const PREVIEW_ID_MIDDLE:int = 201;
      
      public static const PREVIEW_ID_BIG:int = 203;
      
      public var hasExpandButton:Boolean;
      
      public var id:int;
      
      public var currencyType:int;
      
      public var useAdditionalPremium:UseAdditionalPremiumEnum;
      
      public var directly:Boolean;
      
      public var buttonPosition:String;
      
      public var expandGroundPreviewId:int;
      
      public var tubeClipClassName:String;
      
      public var isBusStation:Boolean;
      
      public function BasicTubeVO()
      {
         super();
         name = "";
         group = "Tube";
         updateInterval = 1000;
         walkable = false;
         wasOnMap = true;
      }
      
      public function get userHasResourcesForBuy() : Boolean
      {
         return GalaxyModel.stationData.stationResource.playerHasEnoughRessourcesToBuy(GalaxyModel.expansionData.getExpansionCostByExpansionAmount(GalaxyModel.stationData.expansionAmount));
      }
      
      public function get userHasC2ForBuy() : Boolean
      {
         return GalaxyModel.userData.premium >= Math.ceil(GalaxyModel.expansionData.getExpansionCostByExpansionAmount(GalaxyModel.stationData.expansionAmount).modifiedCostPremium);
      }
      
      public function get userHasLevelForBuyPremium() : Boolean
      {
         return true;
      }
      
      public function get userHasLevelForBuyNormal() : Boolean
      {
         return GalaxyModel.userData.userLevel >= GalaxyModel.expansionData.getNeededLevelForExpansionAmount(GalaxyModel.stationData.expansionAmount);
      }
   }
}

