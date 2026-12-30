public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRulePublishAttributes: Hashable, Sendable, JSON.Coded {
        public var isPublished: Bool

        public init(isPublished: Bool) {
            self.isPublished = isPublished
        }
    }
}
