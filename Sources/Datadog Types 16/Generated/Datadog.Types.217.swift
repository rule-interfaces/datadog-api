public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var commitments: [Datadog.CommitmentsListItem]
        public var meta: Datadog.CommitmentsListMeta?
        public var queryDefinition: Datadog.CommitmentsQueryDefinition?

        public init(commitments: [Datadog.CommitmentsListItem], meta: Datadog.CommitmentsListMeta? = nil, queryDefinition: Datadog.CommitmentsQueryDefinition? = nil) {
            self.commitments = commitments
            self.meta = meta
            self.queryDefinition = queryDefinition
        }
    }
}
