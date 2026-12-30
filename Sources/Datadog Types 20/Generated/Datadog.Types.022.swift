public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomCostsFileMetadataHighLevel?
        public var meta: Datadog.CustomCostUploadResponseMeta?

        public init(data: Datadog.CustomCostsFileMetadataHighLevel? = nil, meta: Datadog.CustomCostUploadResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
