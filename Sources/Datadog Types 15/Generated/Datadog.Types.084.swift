public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.VariantResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.VariantResponseData.TypeValue

        public init(attributes: Datadog.VariantResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .variants
        }

        private init(attributes: Datadog.VariantResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.VariantResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.VariantResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.VariantResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}
