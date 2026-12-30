public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyTagPolicyCreateRequest: Hashable, Sendable, JSON.Coded {
        public var tagKey: String
        public var tagKeyRequired: Bool
        public var validTagValues: [String]

        public init(tagKey: String, tagKeyRequired: Bool, validTagValues: [String]) {
            self.tagKey = tagKey
            self.tagKeyRequired = tagKeyRequired
            self.validTagValues = validTagValues
        }
    }
}
