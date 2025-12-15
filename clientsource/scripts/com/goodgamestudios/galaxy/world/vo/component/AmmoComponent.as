package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   
   public class AmmoComponent extends AComponent
   {
      
      public static const TYPE:String = "Ammo";
      
      private var _damage:int;
      
      private var _range:int;
      
      private var _splashRadius:int;
      
      private var _targets:int;
      
      private var _ammoName:String;
      
      private var _ammoType:String;
      
      private var _unlimited:Boolean;
      
      private var _isAutoReloadAble:Boolean;
      
      private var _isAutoReloading:Boolean;
      
      private var _exitAni:Boolean;
      
      private var _hitAni:Boolean;
      
      private var _moveSpeed:int;
      
      private var _assetId:int;
      
      private var _packageID:int;
      
      public function AmmoComponent()
      {
         super();
         type = TYPE;
      }
      
      public function get damage() : Number
      {
         return this._damage;
      }
      
      public function set damage(param1:Number) : void
      {
         this._damage = param1;
      }
      
      public function get range() : Number
      {
         return this._range;
      }
      
      public function set range(param1:Number) : void
      {
         this._range = param1;
      }
      
      public function get splashRadius() : Number
      {
         return this._splashRadius;
      }
      
      public function set splashRadius(param1:Number) : void
      {
         this._splashRadius = param1;
      }
      
      public function get targets() : int
      {
         return this._targets;
      }
      
      public function set targets(param1:int) : void
      {
         this._targets = param1;
      }
      
      public function get ammoName() : String
      {
         return this._ammoName;
      }
      
      public function set ammoName(param1:String) : void
      {
         this._ammoName = param1;
      }
      
      public function get ammoFireAssetClassName() : String
      {
         return this.ammoName + "_AmmoFireAsset_" + this.assetId;
      }
      
      public function get ammoType() : String
      {
         return this._ammoType;
      }
      
      public function get ammoHitAssetClassName() : String
      {
         return this.ammoName + "_AmmoHitAsset_" + this.assetId;
      }
      
      public function set ammoType(param1:String) : void
      {
         this._ammoType = param1;
      }
      
      public function get unlimited() : Boolean
      {
         return this._unlimited;
      }
      
      public function set unlimited(param1:Boolean) : void
      {
         this._unlimited = param1;
      }
      
      public function get isAutoReloadAble() : Boolean
      {
         return this._isAutoReloadAble;
      }
      
      public function set isAutoReloadAble(param1:Boolean) : void
      {
         this._isAutoReloadAble = param1;
      }
      
      public function get isAutoReloading() : Boolean
      {
         return this._isAutoReloading;
      }
      
      public function set isAutoReloading(param1:Boolean) : void
      {
         this._isAutoReloading = param1;
      }
      
      public function get exitAni() : Boolean
      {
         return this._exitAni;
      }
      
      public function set exitAni(param1:Boolean) : void
      {
         this._exitAni = param1;
      }
      
      public function get hitAni() : Boolean
      {
         return this._hitAni;
      }
      
      public function set hitAni(param1:Boolean) : void
      {
         this._hitAni = param1;
      }
      
      public function get moveSpeed() : int
      {
         return this._moveSpeed;
      }
      
      public function set moveSpeed(param1:int) : void
      {
         this._moveSpeed = param1;
      }
      
      public function get assetId() : int
      {
         return this._assetId;
      }
      
      public function set assetId(param1:int) : void
      {
         this._assetId = param1;
      }
      
      public function get packageID() : int
      {
         return this._packageID;
      }
      
      public function set packageID(param1:int) : void
      {
         this._packageID = param1;
      }
   }
}

