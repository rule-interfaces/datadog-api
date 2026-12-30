import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringThirdPartyRootQuery: Hashable, Sendable, JSON.Coded {
        @Named("groupByFields")
        public var groupByFields: [String]?
        public var query: String?

        public init(groupByFields: [String]? = nil, query: String? = nil) {
            self.groupByFields = groupByFields
            self.query = query
        }
    }
}
