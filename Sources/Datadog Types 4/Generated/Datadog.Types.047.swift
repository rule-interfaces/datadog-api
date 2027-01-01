public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCursorMeta: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteExperimentsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var experimentIds: [String]

        public init(experimentIds: [String]) {
            self.experimentIds = experimentIds
        }
    }
}
