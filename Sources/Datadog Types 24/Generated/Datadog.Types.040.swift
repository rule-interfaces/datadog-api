public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2RequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ExperimentsPatchExperimentV2RequestData.TypeValue
        public var attributes: Datadog.ExperimentsPatchExperimentV2RequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ExperimentsPatchExperimentV2RequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .experiments
        }

        private init(type: Datadog.ExperimentsPatchExperimentV2RequestData.TypeValue, attributes: Datadog.ExperimentsPatchExperimentV2RequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPatchExperimentV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
