public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsStartExperimentV2RequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ExperimentsStartExperimentV2RequestData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .startExperimentRequest
        }

        private init(type: Datadog.ExperimentsStartExperimentV2RequestData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsStartExperimentV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsStartExperimentV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startExperimentRequest = "start-experiment-request"
    }
}
