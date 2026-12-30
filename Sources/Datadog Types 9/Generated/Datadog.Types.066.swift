public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlueprintData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.BlueprintAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.BlueprintData.TypeValue

        public init(attributes: Datadog.BlueprintAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .blueprint
        }

        private init(attributes: Datadog.BlueprintAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.BlueprintData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.BlueprintData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BlueprintData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blueprint
    }
}
