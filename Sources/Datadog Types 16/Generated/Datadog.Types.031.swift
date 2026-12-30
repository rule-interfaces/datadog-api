public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayCaptureUpdateRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayCaptureUpdateRequestData.TypeValue

        public init(attributes: Datadog.AiGatewayCaptureUpdateRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .dataCaptureOverrides
        }

        private init(attributes: Datadog.AiGatewayCaptureUpdateRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayCaptureUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayCaptureUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayCaptureUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataCaptureOverrides = "data-capture-overrides"
    }
}
