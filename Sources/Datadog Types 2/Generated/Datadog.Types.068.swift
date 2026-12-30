public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateJiraIssueRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assigneeId: String?
        public var description: String?
        public var dueDate: String?
        public var fields: JSON?
        public var priority: Datadog.CreateJiraIssueRequestDataAttributes.Priority?
        public var title: String?
        public var typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            assigneeId: String? = nil,
            description: String? = nil,
            dueDate: String? = nil,
            fields: JSON? = nil,
            priority: Datadog.CreateJiraIssueRequestDataAttributes.Priority? = nil,
            title: String? = nil,
            typeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.assigneeId = assigneeId
            self.description = description
            self.dueDate = dueDate
            self.fields = fields
            self.priority = priority
            self.title = title
            self.typeId = typeId
        }
    }
}

extension Datadog.CreateJiraIssueRequestDataAttributes.Priority {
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

extension Datadog.CreateJiraIssueRequestDataAttributes {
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
