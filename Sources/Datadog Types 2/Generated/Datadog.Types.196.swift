public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyDetails: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var tagValues: [String]

        public init(description: String, tagValues: [String]) {
            self.description = description
            self.tagValues = tagValues
        }
    }
}
