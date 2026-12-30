public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var ruleQuery: String
        public var dataExclusionQuery: String?
        public var description: String?
        public var expirationDate: Int64?
        public var startDate: Int64?
        public var suppressionQuery: String?
        public var tags: [String]?

        public init(
            enabled: Bool,
            name: String,
            ruleQuery: String,
            dataExclusionQuery: String? = nil,
            description: String? = nil,
            expirationDate: Int64? = nil,
            startDate: Int64? = nil,
            suppressionQuery: String? = nil,
            tags: [String]? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.ruleQuery = ruleQuery
            self.dataExclusionQuery = dataExclusionQuery
            self.description = description
            self.expirationDate = expirationDate
            self.startDate = startDate
            self.suppressionQuery = suppressionQuery
            self.tags = tags
        }
    }
}
