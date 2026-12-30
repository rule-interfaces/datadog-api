public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsTrafficSummaryV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var isTrafficImbalanced: Bool?
        public var totalSubjects: Int64?
        public var variants: [Datadog.ExperimentsTrafficSummaryV2DTODataAttributesVariantsItems]?

        public init(isTrafficImbalanced: Bool? = nil, totalSubjects: Int64? = nil, variants: [Datadog.ExperimentsTrafficSummaryV2DTODataAttributesVariantsItems]? = nil) {
            self.isTrafficImbalanced = isTrafficImbalanced
            self.totalSubjects = totalSubjects
            self.variants = variants
        }
    }
}
