public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentMetricGroupV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .experimentMetricGroups
        }

        private init(attributes: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestDataAttributes, type: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentMetricGroups = "experiment-metric-groups"
    }
}
