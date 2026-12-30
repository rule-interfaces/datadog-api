public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLinearIssueRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assigneeId: String?
        public var description: String?
        public var dueDate: String?
        public var labelIds: [String]?
        public var linearProjectId: String?
        public var priority: Datadog.CreateLinearIssueRequestDataAttributes.Priority?
        public var title: String?
        public var typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            assigneeId: String? = nil,
            description: String? = nil,
            dueDate: String? = nil,
            labelIds: [String]? = nil,
            linearProjectId: String? = nil,
            priority: Datadog.CreateLinearIssueRequestDataAttributes.Priority? = nil,
            title: String? = nil,
            typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.assigneeId = assigneeId
            self.description = description
            self.dueDate = dueDate
            self.labelIds = labelIds
            self.linearProjectId = linearProjectId
            self.priority = priority
            self.title = title
            self.typeId = typeId
        }
    }
}

extension Datadog.CreateLinearIssueRequestDataAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_DEFINED": .notDefined
            case "P1": .p1
            case "P2": .p2
            case "P3": .p3
            case "P4": .p4
            case "P5": .p5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notDefined: "NOT_DEFINED"
        case .p1: "P1"
        case .p2: "P2"
        case .p3: "P3"
        case .p4: "P4"
        case .p5: "P5"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateLinearIssueRequestDataAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notDefined
        case p1
        case p2
        case p3
        case p4
        case p5
        case other(String)
    }
}
