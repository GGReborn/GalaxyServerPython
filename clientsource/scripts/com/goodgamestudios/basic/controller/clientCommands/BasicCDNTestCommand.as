package com.goodgamestudios.basic.controller.clientCommands
{
   import br.com.stimuli.loading.BulkLoader;
   import br.com.stimuli.loading.loadingtypes.LoadingItem;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.language.countryMapper.GGSCountryController;
   import com.goodgamestudios.tracking.PackageDownloadEvent;
   import com.goodgamestudios.tracking.TrackingCache;
   import flash.events.Event;
   
   public class BasicCDNTestCommand extends SimpleCommand
   {
      
      private const CD_NETWORKS:String = "http://cdnwtest.goodgamestudios.com";
      
      private const AKAMAI:String = "http://files-ak.goodgamestudios.com";
      
      private const LEASEWEB_FILESERVER:String = "http://files.goodgamestudios.com";
      
      private const CLOUDFRONT:String = "http://files-cl.goodgamestudios.com";
      
      private var envGlobals:IEnvironmentGlobals;
      
      private var cdnLoader:BulkLoader = new BulkLoader("cdnLoader",1);
      
      public function BasicCDNTestCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         if(param1)
         {
            this.envGlobals = param1 as IEnvironmentGlobals;
            if(this.envGlobals.isFirstVisitOfGGS && this.envGlobals.isLocal == false)
            {
               _loc2_ = "";
               _loc3_ = Math.random();
               if(_loc3_ <= 0.25)
               {
                  _loc2_ = this.CD_NETWORKS;
               }
               else if(_loc3_ <= 0.5)
               {
                  _loc2_ = this.AKAMAI;
               }
               else if(_loc3_ <= 0.75)
               {
                  _loc2_ = this.LEASEWEB_FILESERVER;
               }
               else if(_loc3_ <= 1)
               {
                  _loc2_ = this.CLOUDFRONT;
               }
               this.loadCDNTest(_loc2_);
               this.cdnLoader.start();
            }
         }
      }
      
      private function loadCDNTest(param1:String) : void
      {
         this.cdnLoader.add(param1 + "/cdnTestFile.jpg",{"id":param1});
         var _loc2_:LoadingItem = this.cdnLoader.get(param1);
         _loc2_.addEventListener(Event.COMPLETE,this.sendTrackingEvent);
      }
      
      private function sendTrackingEvent(param1:Event) : void
      {
         var _loc2_:LoadingItem = param1.currentTarget as LoadingItem;
         _loc2_.removeEventListener(Event.COMPLETE,this.sendTrackingEvent);
         var _loc3_:Number = _loc2_.totalTime - _loc2_.startTime;
         var _loc4_:PackageDownloadEvent = TrackingCache.getInstance().getEvent(PackageDownloadEvent.EVENT_ID) as PackageDownloadEvent;
         _loc4_.gameId = this.envGlobals.gameId;
         _loc4_.instanceID = BasicModel.instanceProxy.selectedInstanceVO.instanceId;
         _loc4_.networkId = this.envGlobals.networkId;
         _loc4_.playerID = BasicModel.userData.playerID;
         _loc4_.accountID = this.envGlobals.accountId;
         _loc4_.downloadDuration = _loc3_;
         _loc4_.downloadSize = _loc2_.bytesTotal;
         _loc4_.downloadURL = _loc2_.id;
         _loc4_.countryCode = GGSCountryController.instance.currentCountry.ggsCountryCode;
         TrackingCache.getInstance().sendEvent(PackageDownloadEvent.EVENT_ID);
      }
   }
}

