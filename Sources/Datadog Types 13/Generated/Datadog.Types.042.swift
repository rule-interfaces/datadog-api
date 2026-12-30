public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchComponentRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchComponentRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.PatchComponentRequestData.TypeValue

        public init(attributes: Datadog.PatchComponentRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .components
        }

        private init(attributes: Datadog.PatchComponentRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.PatchComponentRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PatchComponentRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchComponentRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case components
    }
}
