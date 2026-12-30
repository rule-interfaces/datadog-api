public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentSpanDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentSpanWithEvals
        public var id: String
        public let type: Datadog.LLMObsExperimentSpanDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsExperimentSpanWithEvals, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .experiments
        }

        private init(attributes: Datadog.LLMObsExperimentSpanWithEvals, id: String, type: Datadog.LLMObsExperimentSpanDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentSpanDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentSpanDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
