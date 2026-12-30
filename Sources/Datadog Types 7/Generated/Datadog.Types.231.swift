public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategySpecKeyPart: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sourceAttributes: [String]

        public init(name: String, sourceAttributes: [String]) {
            self.name = name
            self.sourceAttributes = sourceAttributes
        }
    }
}
