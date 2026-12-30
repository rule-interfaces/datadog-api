public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalSuggestedActionAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var queryFilter: String?
        public var templateVariables: [String: [String]]?
        public var title: String?
        public var url: String?

        public init(name: String? = nil, queryFilter: String? = nil, templateVariables: [String: [String]]? = nil, title: String? = nil, url: String? = nil) {
            self.name = name
            self.queryFilter = queryFilter
            self.templateVariables = templateVariables
            self.title = title
            self.url = url
        }
    }
}
