public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleOptions: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TagIndexingRuleOptionsData?
        public var version: Int64?

        public init(data: Datadog.TagIndexingRuleOptionsData? = nil, version: Int64? = nil) {
            self.data = data
            self.version = version
        }
    }
}
