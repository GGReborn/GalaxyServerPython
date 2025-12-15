package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1069")]
   public dynamic class BattleUnitSelectionPanel extends MovieClip
   {
      
      public var slotComponent:BattleSlotComponent;
      
      public var btn_units:Btn_Units_Tab;
      
      public var unitSelectionList:BattleUnitSelectionPanelList;
      
      public var capacityComponent:BattleCapacityComponent;
      
      public var btn_rangedweapon:Btn_DistanceWeapons_Tab;
      
      public function BattleUnitSelectionPanel()
      {
         super();
      }
   }
}

