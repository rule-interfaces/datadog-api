public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedAssetMetadataAttributes: Hashable, Sendable, JSON.Coded {
        public var asset: Datadog.ScannedAssetMetadataAsset
        public var firstSuccessTimestamp: String
        public var lastSuccess: Datadog.ScannedAssetMetadataLastSuccess

        public init(asset: Datadog.ScannedAssetMetadataAsset, firstSuccessTimestamp: String, lastSuccess: Datadog.ScannedAssetMetadataLastSuccess) {
            self.asset = asset
            self.firstSuccessTimestamp = firstSuccessTimestamp
            self.lastSuccess = lastSuccess
        }
    }
}
