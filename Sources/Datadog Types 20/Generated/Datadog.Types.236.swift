public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsOnDemandHotspotsScalarResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.CommitmentsScalarColumn]
        public var total: [Datadog.CommitmentsScalarColumn]
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?

        public init(columns: [Datadog.CommitmentsScalarColumn], total: [Datadog.CommitmentsScalarColumn], queryDefinition: Datadog.CommitmentsQueryDefinition? = nil) {
            self.columns = columns
            self.total = total
            self.queryDefinition = queryDefinition
        }
    }
}
