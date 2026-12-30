public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsPublicProtocolResponseData.TypeValue
        public var attributes: Datadog.ExperimentsPublicProtocolResponseDataAttributes?

        @inline(never)
        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsPublicProtocolResponseDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .protocols
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsPublicProtocolResponseData.TypeValue, attributes: Datadog.ExperimentsPublicProtocolResponseDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsPublicProtocolResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPublicProtocolResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocols
    }
}
