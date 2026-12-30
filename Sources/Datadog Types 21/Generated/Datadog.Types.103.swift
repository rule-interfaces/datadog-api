public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchDegradationRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.PatchDegradationRequestData.TypeValue
        public var relationships: Datadog.PatchDegradationRequestDataRelationships?

        public init(attributes: Datadog.PatchDegradationRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.PatchDegradationRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .degradations
        }

        private init(
            attributes: Datadog.PatchDegradationRequestDataAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.PatchDegradationRequestData.TypeValue,
            relationships: Datadog.PatchDegradationRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.PatchDegradationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchDegradationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradations
    }
}
