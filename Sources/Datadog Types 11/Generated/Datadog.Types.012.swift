public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsConcludeExperimentV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsConcludeExperimentV2RequestDataAttributes
        public let type: Datadog.ExperimentsConcludeExperimentV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsConcludeExperimentV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .concludeExperimentRequest
        }

        private init(attributes: Datadog.ExperimentsConcludeExperimentV2RequestDataAttributes, type: Datadog.ExperimentsConcludeExperimentV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsConcludeExperimentV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsConcludeExperimentV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case concludeExperimentRequest = "conclude-experiment-request"
    }
}
