public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSuppressionUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var dataExclusionQuery: String?
        public var description: String?
        public var enabled: Bool?
        public var expirationDate: Int64?
        public var name: String?
        public var ruleQuery: String?
        public var startDate: Int64?
        public var suppressionQuery: String?
        public var tags: [String]?
        public var version: Int32?

        public init(
            dataExclusionQuery: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expirationDate: Int64? = nil,
            name: String? = nil,
            ruleQuery: String? = nil,
            startDate: Int64? = nil,
            suppressionQuery: String? = nil,
            tags: [String]? = nil,
            version: Int32? = nil
        ) {
            self.dataExclusionQuery = dataExclusionQuery
            self.description = description
            self.enabled = enabled
            self.expirationDate = expirationDate
            self.name = name
            self.ruleQuery = ruleQuery
            self.startDate = startDate
            self.suppressionQuery = suppressionQuery
            self.tags = tags
            self.version = version
        }
    }
}
