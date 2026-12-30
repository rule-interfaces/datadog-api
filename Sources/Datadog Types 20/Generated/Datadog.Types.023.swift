public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileGetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomCostsFileMetadataWithContentHighLevel?
        public var meta: Datadog.CustomCostGetResponseMeta?

        public init(data: Datadog.CustomCostsFileMetadataWithContentHighLevel? = nil, meta: Datadog.CustomCostGetResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
