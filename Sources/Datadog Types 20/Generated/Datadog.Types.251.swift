public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsVariantResultsV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentCount: Int64?
        public var experimentId: String?
        public var isControl: Bool?
        public var metrics: [Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems]?
        public var variantKey: String?
        public var variantName: String?

        public init(
            assignmentCount: Int64? = nil,
            experimentId: String? = nil,
            isControl: Bool? = nil,
            metrics: [Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems]? = nil,
            variantKey: String? = nil,
            variantName: String? = nil
        ) {
            self.assignmentCount = assignmentCount
            self.experimentId = experimentId
            self.isControl = isControl
            self.metrics = metrics
            self.variantKey = variantKey
            self.variantName = variantName
        }
    }
}
