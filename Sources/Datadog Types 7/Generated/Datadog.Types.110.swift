public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleRevisionsResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var totalFilteredCount: Int64

        public init(totalFilteredCount: Int64) {
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
