public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigPatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool
        public var cudMetadataConfig: Datadog.GCPCudMetadataConfigPatch?

        public init(isEnabled: Bool, cudMetadataConfig: Datadog.GCPCudMetadataConfigPatch? = nil) {
            self.isEnabled = isEnabled
            self.cudMetadataConfig = cudMetadataConfig
        }
    }
}
