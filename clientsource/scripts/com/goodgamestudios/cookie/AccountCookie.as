package com.goodgamestudios.cookie
{
   import com.goodgamestudios.constants.enums.CDN;
   import flash.net.SharedObject;
   
   public class AccountCookie
   {
      
      public static const NAME:String = "GGSAccount";
      
      private var sharedObject:SharedObject;
      
      private var _accountId:String;
      
      private var _isNewAccount:Boolean;
      
      private var _campaignData:Object;
      
      private var _cdn:CDN;
      
      private var _abTestLPData:Object;
      
      private var _testId:String = "0";
      
      private var _caseId:String = "0";
      
      public function AccountCookie()
      {
         super();
      }
      
      public function initialize(param1:SharedObject) : void
      {
         if(!param1)
         {
            throw new Error("Cookie must not be null!");
         }
         this.sharedObject = param1;
         this.readAndUpdateSharedObject();
      }
      
      private function readAndUpdateSharedObject() : void
      {
         if(!this.sharedObject.data.accountId)
         {
            this._isNewAccount = true;
            this.sharedObject.data.accountId = new Date().time.toString() + (Math.random() * 999999).toFixed();
         }
         this._accountId = this.sharedObject.data.accountId;
         this._campaignData = this.sharedObject.data.campaignData;
         this.sharedObject.data.campaignData = null;
         this._abTestLPData = this.sharedObject.data.abTestLPData;
         this.sharedObject.data.abTestLPData = null;
         if(this._abTestLPData)
         {
            this._testId = this._abTestLPData[ABTestLPDataConstants.TEST_ID];
            this._caseId = this._abTestLPData[ABTestLPDataConstants.CASE_ID];
         }
         this._cdn = CDN.getByAbbreviation(this.sharedObject.data.cdn);
         this.writeToSharedObject();
      }
      
      private function writeToSharedObject() : void
      {
         try
         {
            CookieHelper.checkAndSaveStatus(this.sharedObject);
         }
         catch(e:Error)
         {
            throw Error("AccountCookie, writeToSharedObject() -> saving account-cookie failed!");
         }
      }
      
      public function get accountId() : String
      {
         return this._accountId;
      }
      
      public function get isNewAccount() : Boolean
      {
         return this._isNewAccount;
      }
      
      public function get campaignData() : Object
      {
         return this._campaignData;
      }
      
      public function clearCampaignData() : void
      {
         this._campaignData = null;
      }
      
      public function get cdn() : CDN
      {
         return this._cdn;
      }
      
      public function set cdn(param1:CDN) : void
      {
         this._cdn = param1;
         this.sharedObject.data.cdn = this._cdn.abbreviation;
         this.writeToSharedObject();
      }
      
      public function get testId() : String
      {
         return this._testId;
      }
      
      public function get caseId() : String
      {
         return this._caseId;
      }
   }
}

