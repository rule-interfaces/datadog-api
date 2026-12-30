public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureDeleteRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayCaptureDeleteRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayCaptureDeleteRequestData.TypeValue

        public init(attributes: Datadog.AiGatewayCaptureDeleteRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .dataCaptureOverrides
        }

        private init(attributes: Datadog.AiGatewayCaptureDeleteRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayCaptureDeleteRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayCaptureDeleteRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayCaptureDeleteRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataCaptureOverrides = "data-capture-overrides"
    }
}
