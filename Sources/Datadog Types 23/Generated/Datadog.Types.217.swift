public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationSearchDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsExperimentationSearchResults
        public var id: String
        public let type: Datadog.LLMObsExperimentationSearchDataResponse.TypeValue

        public init(attributes: Datadog.LLMObsExperimentationSearchResults, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .experimentation
        }

        private init(attributes: Datadog.LLMObsExperimentationSearchResults, id: String, type: Datadog.LLMObsExperimentationSearchDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsExperimentationSearchDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsExperimentationSearchDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentation
    }
}
