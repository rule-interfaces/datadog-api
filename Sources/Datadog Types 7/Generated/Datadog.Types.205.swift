public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationFinding: Hashable, Sendable, JSON.Coded {
        public var endLine: Int64
        public var resourceName: String
        public var resourceType: String
        public var searchKey: String
        public var startLine: Int64

        public init(endLine: Int64, resourceName: String, resourceType: String, searchKey: String, startLine: Int64) {
            self.endLine = endLine
            self.resourceName = resourceName
            self.resourceType = resourceType
            self.searchKey = searchKey
            self.startLine = startLine
        }
    }
}
