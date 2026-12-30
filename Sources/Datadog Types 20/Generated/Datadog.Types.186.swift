public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AttachmentDataAttributes
        public var id: String
        public var relationships: Datadog.AttachmentDataRelationships
        public let type: Datadog.AttachmentData.TypeValue

        public init(attributes: Datadog.AttachmentDataAttributes, id: String, relationships: Datadog.AttachmentDataRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .incidentAttachments
        }

        private init(attributes: Datadog.AttachmentDataAttributes, id: String, relationships: Datadog.AttachmentDataRelationships, type: Datadog.AttachmentData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.AttachmentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AttachmentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentAttachments = "incident_attachments"
    }
}
