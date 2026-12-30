public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAppResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetAppResponseDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.GetAppResponseData.TypeValue

        public init(attributes: Datadog.GetAppResponseDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .appDefinitions
        }

        private init(attributes: Datadog.GetAppResponseDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.GetAppResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GetAppResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetAppResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appDefinitions
    }
}
