public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var childEntityId: String
        public var childEntityType: Datadog.OnCallPageLinkAttributes.ChildEntityType
        public var parentEntityId: String
        public var parentEntityType: Datadog.OnCallPageLinkAttributes.ParentEntityType
        public var relationship: Datadog.OnCallPageLinkAttributes.Relationship

        public init(
            childEntityId: String,
            childEntityType: Datadog.OnCallPageLinkAttributes.ChildEntityType,
            parentEntityId: String,
            parentEntityType: Datadog.OnCallPageLinkAttributes.ParentEntityType,
            relationship: Datadog.OnCallPageLinkAttributes.Relationship
        ) {
            self.childEntityId = childEntityId
            self.childEntityType = childEntityType
            self.parentEntityId = parentEntityId
            self.parentEntityType = parentEntityType
            self.relationship = relationship
        }
    }
}

extension Datadog.OnCallPageLinkAttributes.ChildEntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "case": .`case`
            case "incident": .incident
            case "page": .page
            case "agent_conversation": .agentConversation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`case`: "case"
        case .incident: "incident"
        case .page: "page"
        case .agentConversation: "agent_conversation"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageLinkAttributes.ParentEntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "case": .`case`
            case "incident": .incident
            case "page": .page
            case "agent_conversation": .agentConversation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`case`: "case"
        case .incident: "incident"
        case .page: "page"
        case .agentConversation: "agent_conversation"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageLinkAttributes.Relationship {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "relates_to": .relatesTo
            case "causes": .causes
            case "blocks": .blocks
            case "duplicates": .duplicates
            case "parent_of": .parentOf
            case "successor_of": .successorOf
            case "escalates_to": .escalatesTo
            case "pages": .pages
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relatesTo: "relates_to"
        case .causes: "causes"
        case .blocks: "blocks"
        case .duplicates: "duplicates"
        case .parentOf: "parent_of"
        case .successorOf: "successor_of"
        case .escalatesTo: "escalates_to"
        case .pages: "pages"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageLinkAttributes {
    public enum ChildEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `case`
        case incident
        case page
        case agentConversation
        case other(String)
    }
}

extension Datadog.OnCallPageLinkAttributes {
    public enum ParentEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `case`
        case incident
        case page
        case agentConversation
        case other(String)
    }
}

extension Datadog.OnCallPageLinkAttributes {
    public enum Relationship: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relatesTo
        case causes
        case blocks
        case duplicates
        case parentOf
        case successorOf
        case escalatesTo
        case pages
        case other(String)
    }
}
