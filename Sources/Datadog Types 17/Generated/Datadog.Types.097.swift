public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolListResponseData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsPublicProtocolListResponseData.TypeValue
        public var attributes: Datadog.ExperimentsPublicProtocolListResponseDataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsPublicProtocolListResponseDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .protocols
        }

        private init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsPublicProtocolListResponseData.TypeValue,
            attributes: Datadog.ExperimentsPublicProtocolListResponseDataAttributes?
        ) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsPublicProtocolListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPublicProtocolListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocols
    }
}
