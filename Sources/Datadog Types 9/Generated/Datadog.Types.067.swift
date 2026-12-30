public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlueprintMetadataData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.BlueprintMetadataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.BlueprintMetadataData.TypeValue

        public init(attributes: Datadog.BlueprintMetadataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .blueprint
        }

        private init(attributes: Datadog.BlueprintMetadataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.BlueprintMetadataData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.BlueprintMetadataData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BlueprintMetadataData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blueprint
    }
}
