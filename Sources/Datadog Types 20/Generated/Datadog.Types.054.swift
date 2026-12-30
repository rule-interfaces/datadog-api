public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentProtocolRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ExperimentsPatchExperimentProtocolRequestData.TypeValue
        public var attributes: Datadog.ExperimentsPatchExperimentProtocolRequestDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(attributes: Datadog.ExperimentsPatchExperimentProtocolRequestDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .protocols
        }

        private init(
            type: Datadog.ExperimentsPatchExperimentProtocolRequestData.TypeValue,
            attributes: Datadog.ExperimentsPatchExperimentProtocolRequestDataAttributes?,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ExperimentsPatchExperimentProtocolRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPatchExperimentProtocolRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocols
    }
}
