public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentSource: Datadog.GovernanceControlDetectionAttributes.AssignmentSource
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var detectionType: String
        public var displayName: String
        public var priority: Int64
        public var resourceId: String
        public var resourceType: String
        public var state: Datadog.GovernanceControlDetectionAttributes.State
        public var assignedTeam: String?
        public var assignedTo: String?
        public var exceptionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exceptionBy: String?
        public var metadata: JSON?
        public var mitigateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mitigatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            assignmentSource: Datadog.GovernanceControlDetectionAttributes.AssignmentSource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            detectionType: String,
            displayName: String,
            priority: Int64,
            resourceId: String,
            resourceType: String,
            state: Datadog.GovernanceControlDetectionAttributes.State,
            assignedTeam: String? = nil,
            assignedTo: String? = nil,
            exceptionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exceptionBy: String? = nil,
            metadata: JSON? = nil,
            mitigateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mitigatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.assignmentSource = assignmentSource
            self.createdAt = createdAt
            self.detectionType = detectionType
            self.displayName = displayName
            self.priority = priority
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.state = state
            self.assignedTeam = assignedTeam
            self.assignedTo = assignedTo
            self.exceptionAt = exceptionAt
            self.exceptionBy = exceptionBy
            self.metadata = metadata
            self.mitigateAfter = mitigateAfter
            self.mitigatedAt = mitigatedAt
        }
    }
}

extension Datadog.GovernanceControlDetectionAttributes.AssignmentSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_resolved": .autoResolved
            case "manual": .manual
            case "reassigned": .reassigned
            case "cleared": .cleared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoResolved: "auto_resolved"
        case .manual: "manual"
        case .reassigned: "reassigned"
        case .cleared: "cleared"
        case .other(let value): value
        }
    }
}

extension Datadog.GovernanceControlDetectionAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "exception": .exception
            case "mitigated": .mitigated
            case "inactive": .inactive
            case "obsolete": .obsolete
            case "resolved_externally": .resolvedExternally
            case "mitigation_in_progress": .mitigationInProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .exception: "exception"
        case .mitigated: "mitigated"
        case .inactive: "inactive"
        case .obsolete: "obsolete"
        case .resolvedExternally: "resolved_externally"
        case .mitigationInProgress: "mitigation_in_progress"
        case .other(let value): value
        }
    }
}

extension Datadog.GovernanceControlDetectionAttributes {
    public enum AssignmentSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoResolved
        case manual
        case reassigned
        case cleared
        case other(String)
    }
}

extension Datadog.GovernanceControlDetectionAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case exception
        case mitigated
        case inactive
        case obsolete
        case resolvedExternally
        case mitigationInProgress
        case other(String)
    }
}
