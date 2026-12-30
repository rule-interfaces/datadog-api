public import Coder
public import Datadog_Types_1
public import Datadog_Types_23
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsExperimentV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes?

        @inline(never)
        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experiments
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsExperimentV2DTOData.TypeValue, attributes: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsExperimentV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsExperimentV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
