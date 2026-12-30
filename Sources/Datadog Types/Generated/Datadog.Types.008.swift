public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpdateAppRequestData.TypeValue
        public var attributes: Datadog.UpdateAppRequestDataAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.UpdateAppRequestDataAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .appDefinitions
        }

        private init(type: Datadog.UpdateAppRequestData.TypeValue, attributes: Datadog.UpdateAppRequestDataAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UpdateAppRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateAppRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appDefinitions
    }
}
