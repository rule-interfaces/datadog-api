public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserJourneySearch: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var nodeObjects: [String: Datadog.V1ProductAnalyticsBaseQuery]
        public var filters: Datadog.UserJourneySearchFilters?
        public var joinKeys: Datadog.UserJourneyJoinKeys?
        public var stepAliases: [String: String]?

        public init(
            expression: String,
            nodeObjects: [String: Datadog.V1ProductAnalyticsBaseQuery],
            filters: Datadog.UserJourneySearchFilters? = nil,
            joinKeys: Datadog.UserJourneyJoinKeys? = nil,
            stepAliases: [String: String]? = nil
        ) {
            self.expression = expression
            self.nodeObjects = nodeObjects
            self.filters = filters
            self.joinKeys = joinKeys
            self.stepAliases = stepAliases
        }
    }
}
