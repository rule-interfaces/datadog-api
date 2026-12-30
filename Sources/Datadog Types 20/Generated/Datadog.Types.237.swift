public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsScalarResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.CommitmentsScalarColumn]
        public var meta: Datadog.CommitmentsUnusedCostMeta?
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?

        public init(columns: [Datadog.CommitmentsScalarColumn], meta: Datadog.CommitmentsUnusedCostMeta? = nil, queryDefinition: Datadog.CommitmentsQueryDefinition? = nil) {
            self.columns = columns
            self.meta = meta
            self.queryDefinition = queryDefinition
        }
    }
}
