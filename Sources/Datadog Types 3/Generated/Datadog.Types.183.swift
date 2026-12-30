public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsTrafficSummaryV2DTODataAttributesVariantsItems: Hashable, Sendable, JSON.Coded {
        public var exposureCount: Int64?
        public var variantKey: String?
        public var variantName: String?

        public init(exposureCount: Int64? = nil, variantKey: String? = nil, variantName: String? = nil) {
            self.exposureCount = exposureCount
            self.variantKey = variantKey
            self.variantName = variantName
        }
    }
}
