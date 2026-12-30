public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_24
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowListItemAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var published: Bool?
        @Named("runAsUserMode")
        public var runAsUserMode: Datadog.WorkflowListItemAttributes.RunAsUserMode?
        @Named("sensitivePrivileges")
        public var sensitivePrivileges: Bool?
        public var spec: Datadog.Spec?
        public var tags: [String]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            published: Bool? = nil,
            runAsUserMode: Datadog.WorkflowListItemAttributes.RunAsUserMode? = nil,
            sensitivePrivileges: Bool? = nil,
            spec: Datadog.Spec? = nil,
            tags: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.description = description
            self.published = published
            self.runAsUserMode = runAsUserMode
            self.sensitivePrivileges = sensitivePrivileges
            self.spec = spec
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.WorkflowListItemAttributes.RunAsUserMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "owner": .owner
            case "service_account": .serviceAccount
            case "initiator": .initiator
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .owner: "owner"
        case .serviceAccount: "service_account"
        case .initiator: "initiator"
        case .other(let value): value
        }
    }
}

extension Datadog.WorkflowListItemAttributes {
    public enum RunAsUserMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case serviceAccount
        case initiator
        case other(String)
    }
}
