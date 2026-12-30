public import Coder
public import Datadog_Types_1
public import Datadog_Types_20
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FormDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FormData.TypeValue

        @inline(never)
        public init(attributes: Datadog.FormDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .forms
        }

        private init(attributes: Datadog.FormDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FormData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FormData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FormData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forms
    }
}
