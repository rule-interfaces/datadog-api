public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCancelExperimentV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCancelExperimentV2RequestDataAttributes
        public let type: Datadog.ExperimentsCancelExperimentV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsCancelExperimentV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .cancelExperimentRequest
        }

        private init(attributes: Datadog.ExperimentsCancelExperimentV2RequestDataAttributes, type: Datadog.ExperimentsCancelExperimentV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCancelExperimentV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCancelExperimentV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelExperimentRequest = "cancel-experiment-request"
    }
}
