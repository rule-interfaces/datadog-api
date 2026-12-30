public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigWriteAttributes: Hashable, Sendable, JSON.Coded {
        public var value: JSON

        public init(value: JSON) {
            self.value = value
        }
    }
}
