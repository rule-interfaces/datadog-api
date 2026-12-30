public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRuleReorderResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DueDateRuleReorderItem]

        public init(data: [Datadog.DueDateRuleReorderItem]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertJobResultsToSignalsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConvertJobResultsToSignalsAttributes?
        public var type: String?

        public init(attributes: Datadog.ConvertJobResultsToSignalsAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
