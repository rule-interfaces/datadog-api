public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentMetricGroupMutationV2Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsExperimentMetricGroupMutationV2Data.TypeValue
        public var attributes: Datadog.ExperimentsExperimentMetricGroupV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsExperimentMetricGroupV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experimentMetricGroups
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsExperimentMetricGroupMutationV2Data.TypeValue,
            attributes: Datadog.ExperimentsExperimentMetricGroupV2DTODataAttributes?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsExperimentMetricGroupMutationV2Data.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsExperimentMetricGroupMutationV2Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentMetricGroups = "experiment-metric-groups"
    }
}
