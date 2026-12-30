public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTagValue: Hashable, Sendable, JSON.Coded {
        public var tag: String
        public var values: [String]

        public init(tag: String, values: [String]) {
            self.tag = tag
            self.values = values
        }
    }
}
