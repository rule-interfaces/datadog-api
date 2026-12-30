public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateExperimentV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateExperimentV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsCreateExperimentV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .experiments
        }

        private init(attributes: Datadog.ExperimentsCreateExperimentV2RequestDataAttributes, type: Datadog.ExperimentsCreateExperimentV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateExperimentV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateExperimentV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
