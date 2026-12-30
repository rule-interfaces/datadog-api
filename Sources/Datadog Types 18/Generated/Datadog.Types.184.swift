public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var findings: Datadog.RemediationGroupFindings
        public var groupingDefinitionId: String
        public var owners: Datadog.RemediationGroupOwners
        public var status: Datadog.RemediationGroupAttributes.Status
        public var title: String
        public var assigneeId: String?
        public var imageUpdate: Datadog.RemediationGroupImageUpdate?
        public var packageUpdate: Datadog.RemediationGroupPackageUpdate?

        public init(
            findings: Datadog.RemediationGroupFindings,
            groupingDefinitionId: String,
            owners: Datadog.RemediationGroupOwners,
            status: Datadog.RemediationGroupAttributes.Status,
            title: String,
            assigneeId: String? = nil,
            imageUpdate: Datadog.RemediationGroupImageUpdate? = nil,
            packageUpdate: Datadog.RemediationGroupPackageUpdate? = nil
        ) {
            self.findings = findings
            self.groupingDefinitionId = groupingDefinitionId
            self.owners = owners
            self.status = status
            self.title = title
            self.assigneeId = assigneeId
            self.imageUpdate = imageUpdate
            self.packageUpdate = packageUpdate
        }
    }
}

extension Datadog.RemediationGroupAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "triage": .triage
            case "open": .open
            case "in_progress": .inProgress
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triage: "triage"
        case .open: "open"
        case .inProgress: "in_progress"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Datadog.RemediationGroupAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triage
        case open
        case inProgress
        case closed
        case other(String)
    }
}
