package com.goodgamestudios.galaxy.model.components.battle
{
   import com.goodgamestudios.galaxy.constants.shared.SharedConstants;
   import com.goodgamestudios.galaxy.factories.PVEStationNameGenerator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.utils.Dictionary;
   
   public class GalaxyBattleLogData
   {
      
      public var attackerFaction:int;
      
      public var defenderFaction:int;
      
      public var attackerName:String;
      
      public var attackerAllianceName:String;
      
      public var ownerName:String;
      
      public var ownerAllianceName:String;
      
      public var obtainedTitan:int;
      
      public var obtainedSilicon:int;
      
      public var obtainedEnergy:int;
      
      public var obtainedTitanBoosted:int;
      
      public var obtainedSilicoBoosted:int;
      
      public var obtainedEnergyBoosted:int;
      
      public var resourceLootBoost:int;
      
      public var battleXP:int;
      
      public var veteranXP:int;
      
      public var totalXP:int;
      
      public var premium:int;
      
      public var destroyedBuildings:Dictionary;
      
      public var destroyedUnits:Dictionary;
      
      public var usedUnits:Dictionary;
      
      public var attackerStationID:int;
      
      public var ownerStationID:int;
      
      public var attackerID:int;
      
      public var ownerID:int;
      
      public var ownerAllianceStatus:int;
      
      public var attackerAllianceStatus:int;
      
      public var attackerStationX:int;
      
      public var attackerStationY:int;
      
      public var ownerStationX:int;
      
      public var ownerStationY:int;
      
      public var ownerStationName:String;
      
      public var attackerStationName:String;
      
      public var isRetreat:Boolean;
      
      public var winnerID:int;
      
      public var attackerLevel:int;
      
      public var ownerLevel:int;
      
      public var isMessage:Boolean = false;
      
      public var startTime:Number;
      
      public var fightDate:String;
      
      public var fightTime:String;
      
      public var percentualXPBonusBoost:Number;
      
      public var percentualXPBonusAlliance:Number;
      
      public var honorPoints:Number;
      
      public var totalHonorPoints:Number;
      
      public var percentualHonorBonusBoost:Number;
      
      public var percentualHonorBonusAlliance:Number;
      
      public function GalaxyBattleLogData()
      {
         super();
      }
      
      public function parseLog(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         this.attackerName = param1.AN ? param1.AN : "";
         this.attackerAllianceName = param1.AA;
         this.ownerName = param1.ON;
         this.ownerAllianceName = param1.OA;
         this.obtainedTitan = param1.T;
         this.obtainedSilicon = param1.S;
         this.obtainedEnergy = param1.E;
         this.obtainedEnergyBoosted = param1.EB;
         this.obtainedSilicoBoosted = param1.SB;
         this.obtainedTitanBoosted = param1.TB;
         this.resourceLootBoost = param1.LB;
         this.battleXP = param1.BXP;
         this.veteranXP = param1.VXP;
         this.totalXP = param1.TXP;
         this.premium = param1.P;
         this.ownerStationID = param1.OSID;
         this.isRetreat = param1.R;
         this.winnerID = param1.WID;
         this.attackerLevel = param1.AL;
         this.ownerLevel = param1.OL;
         this.isMessage = param1.IM;
         this.attackerFaction = param1.AF;
         this.defenderFaction = param1.OF;
         this.attackerID = param1.AID;
         this.ownerID = param1.OID;
         this.startTime = param1.SSST;
         if(this.ownerID == -1)
         {
            this.ownerName = PVEStationNameGenerator.instance().getName(this.ownerStationID,this.ownerLevel);
         }
         this.attackerAllianceStatus = param1.AAP;
         this.ownerAllianceStatus = param1.OAP;
         this.attackerStationX = param1.ASX;
         this.attackerStationY = param1.ASY;
         this.ownerStationX = param1.OSX;
         this.ownerStationY = param1.OSY;
         this.attackerStationID = param1.ASID ? int(param1.ASID) : -1;
         this.ownerStationName = param1.OSN;
         this.attackerStationName = param1.ASN ? param1.ASN : "";
         this.percentualXPBonusAlliance = param1.PXBA ? Number(param1.PXBA) : 0;
         this.percentualXPBonusBoost = param1.PXBB ? Number(param1.PXBB) : 0;
         this.honorPoints = param1.HP ? Number(param1.HP) : 0;
         this.totalHonorPoints = param1.THP ? Number(param1.THP) : 0;
         this.percentualHonorBonusAlliance = param1.PHBA ? Number(param1.PHBA) : 0;
         this.percentualHonorBonusBoost = param1.PHB ? Number(param1.PHB) : 0;
         this.destroyedBuildings = new Dictionary();
         for each(_loc2_ in param1.DB)
         {
            this.destroyedBuildings[_loc2_.WID] = _loc2_.A;
         }
         this.destroyedUnits = new Dictionary();
         for each(_loc3_ in param1.DU)
         {
            this.destroyedUnits[_loc3_.WID] = _loc3_.A;
         }
         this.usedUnits = new Dictionary();
         for each(_loc4_ in param1.UU)
         {
            this.usedUnits[_loc4_.BID] = _loc4_.A;
         }
      }
      
      public function get canStartSecondWave() : Boolean
      {
         return GalaxyModel.battleData.waveCount < SharedConstants.BATTLE_WAVE_COUNT;
      }
   }
}

