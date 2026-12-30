public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentIntegrationMetadataAttributes: Hashable, Sendable, JSON.Coded {
        public var integrationType: Int32
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var incidentId: String?
        public var metadata: Datadog.IncidentIntegrationMetadataMetadata?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Int32?

        public init(
            integrationType: Int32,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            incidentId: String? = nil,
            metadata: Datadog.IncidentIntegrationMetadataMetadata? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Int32? = nil
        ) {
            self.integrationType = integrationType
            self.created = created
            self.incidentId = incidentId
            self.metadata = metadata
            self.modified = modified
            self.status = status
        }
    }
}
