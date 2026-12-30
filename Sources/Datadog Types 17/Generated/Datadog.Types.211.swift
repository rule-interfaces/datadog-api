public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_4
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var archived: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var caseId: Int64?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerImpactDuration: Int64?
        public var customerImpactEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerImpactScope: String?
        public var customerImpactStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerImpacted: Bool?
        public var declared: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var declaredBy: Datadog.IncidentNonDatadogCreator?
        public var declaredByUuid: String?
        public var detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fields: [String: Datadog.IncidentFieldAttributes]?
        public var incidentTypeUuid: String?
        public var isTest: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var nonDatadogCreator: Datadog.IncidentNonDatadogCreator?
        public var notificationHandles: [Datadog.IncidentNotificationHandle]?
        public var publicId: Int64?
        public var resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var severity: Datadog.IncidentResponseAttributes.Severity?
        public var state: String?
        public var timeToDetect: Int64?
        public var timeToInternalResponse: Int64?
        public var timeToRepair: Int64?
        public var timeToResolve: Int64?
        public var visibility: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            title: String,
            archived: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            caseId: Int64? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerImpactDuration: Int64? = nil,
            customerImpactEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerImpactScope: String? = nil,
            customerImpactStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerImpacted: Bool? = nil,
            declared: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            declaredBy: Datadog.IncidentNonDatadogCreator? = nil,
            declaredByUuid: String? = nil,
            detected: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fields: [String: Datadog.IncidentFieldAttributes]? = nil,
            incidentTypeUuid: String? = nil,
            isTest: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nonDatadogCreator: Datadog.IncidentNonDatadogCreator? = nil,
            notificationHandles: [Datadog.IncidentNotificationHandle]? = nil,
            publicId: Int64? = nil,
            resolved: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            severity: Datadog.IncidentResponseAttributes.Severity? = nil,
            state: String? = nil,
            timeToDetect: Int64? = nil,
            timeToInternalResponse: Int64? = nil,
            timeToRepair: Int64? = nil,
            timeToResolve: Int64? = nil,
            visibility: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.title = title
            self.archived = archived
            self.caseId = caseId
            self.created = created
            self.customerImpactDuration = customerImpactDuration
            self.customerImpactEnd = customerImpactEnd
            self.customerImpactScope = customerImpactScope
            self.customerImpactStart = customerImpactStart
            self.customerImpacted = customerImpacted
            self.declared = declared
            self.declaredBy = declaredBy
            self.declaredByUuid = declaredByUuid
            self.detected = detected
            self.fields = fields
            self.incidentTypeUuid = incidentTypeUuid
            self.isTest = isTest
            self.modified = modified
            self.nonDatadogCreator = nonDatadogCreator
            self.notificationHandles = notificationHandles
            self.publicId = publicId
            self.resolved = resolved
            self.severity = severity
            self.state = state
            self.timeToDetect = timeToDetect
            self.timeToInternalResponse = timeToInternalResponse
            self.timeToRepair = timeToRepair
            self.timeToResolve = timeToResolve
            self.visibility = visibility
            self.additional = additional
        }
    }
}

extension Datadog.IncidentResponseAttributes.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "SEV-0": .sev0
            case "SEV-1": .sev1
            case "SEV-2": .sev2
            case "SEV-3": .sev3
            case "SEV-4": .sev4
            case "SEV-5": .sev5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .sev0: "SEV-0"
        case .sev1: "SEV-1"
        case .sev2: "SEV-2"
        case .sev3: "SEV-3"
        case .sev4: "SEV-4"
        case .sev5: "SEV-5"
        case .other(let value): value
        }
    }
}

extension Datadog.IncidentResponseAttributes {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case sev0
        case sev1
        case sev2
        case sev3
        case sev4
        case sev5
        case other(String)
    }
}
