public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyDefinition: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        public var entriesPerStep: Int64?
        public var numberOfSteps: Int64?

        public init(source: String, target: String, entriesPerStep: Int64? = nil, numberOfSteps: Int64? = nil) {
            self.source = source
            self.target = target
            self.entriesPerStep = entriesPerStep
            self.numberOfSteps = numberOfSteps
        }
    }
}
