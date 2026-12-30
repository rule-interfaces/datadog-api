public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationRuleArrayMetaPage: Hashable, Sendable, JSON.Coded {
        public var nextOffset: Int64?
        public var offset: Int64?
        public var size: Int64?

        public init(nextOffset: Int64? = nil, offset: Int64? = nil, size: Int64? = nil) {
            self.nextOffset = nextOffset
            self.offset = offset
            self.size = size
        }
    }
}
