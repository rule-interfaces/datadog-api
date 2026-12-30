public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsReplaceExperimentProtocolRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsReplaceExperimentProtocolRequestDataAttributes
        public let type: Datadog.ExperimentsReplaceExperimentProtocolRequestData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        @inline(never)
        public init(attributes: Datadog.ExperimentsReplaceExperimentProtocolRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .protocols
        }

        private init(
            attributes: Datadog.ExperimentsReplaceExperimentProtocolRequestDataAttributes,
            type: Datadog.ExperimentsReplaceExperimentProtocolRequestData.TypeValue,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsReplaceExperimentProtocolRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsReplaceExperimentProtocolRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocols
    }
}
