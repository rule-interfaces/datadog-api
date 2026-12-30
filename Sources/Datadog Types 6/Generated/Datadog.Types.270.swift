public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToIncidentAttachmentData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToIncidentAttachmentData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .incidentAttachments
        }

        private init(id: String, type: Datadog.RelationshipToIncidentAttachmentData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToIncidentAttachmentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToIncidentAttachmentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentAttachments = "incident_attachments"
    }
}
