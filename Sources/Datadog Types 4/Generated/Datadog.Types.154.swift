public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationNumberPage: Hashable, Sendable, JSON.Coded {
        public var limit: Int32?
        public var number: Int32?

        public init(limit: Int32? = nil, number: Int32? = nil) {
            self.limit = limit
            self.number = number
        }
    }
}
