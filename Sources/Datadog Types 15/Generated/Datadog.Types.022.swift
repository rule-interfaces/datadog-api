public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateVariantData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateVariantAttributes
        public let type: Datadog.UpdateVariantData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.UpdateVariantAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .variants
        }

        private init(attributes: Datadog.UpdateVariantAttributes, type: Datadog.UpdateVariantData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.UpdateVariantData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateVariantData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}
