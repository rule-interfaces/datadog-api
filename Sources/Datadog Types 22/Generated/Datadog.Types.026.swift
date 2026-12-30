public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFormData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateFormDataAttributes
        public let type: Datadog.UpdateFormData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.UpdateFormDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .forms
        }

        private init(attributes: Datadog.UpdateFormDataAttributes, type: Datadog.UpdateFormData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.UpdateFormData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateFormData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forms
    }
}
