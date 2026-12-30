import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringReferenceTable: Hashable, Sendable, JSON.Coded {
        @Named("checkPresence")
        public var checkPresence: Bool?
        @Named("columnName")
        public var columnName: String?
        @Named("logFieldPath")
        public var logFieldPath: String?
        @Named("ruleQueryName")
        public var ruleQueryName: String?
        @Named("tableName")
        public var tableName: String?

        public init(checkPresence: Bool? = nil, columnName: String? = nil, logFieldPath: String? = nil, ruleQueryName: String? = nil, tableName: String? = nil) {
            self.checkPresence = checkPresence
            self.columnName = columnName
            self.logFieldPath = logFieldPath
            self.ruleQueryName = ruleQueryName
            self.tableName = tableName
        }
    }
}
