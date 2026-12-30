public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_24
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spec: Datadog.Spec
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var published: Bool?
        @Named("runAs")
        public var runAs: Datadog.WorkflowRunAs?
        @Named("runAsUserMode")
        public var runAsUserMode: Datadog.WorkflowDataAttributes.RunAsUserMode?
        @Named("sensitivePrivileges")
        public var sensitivePrivileges: Bool?
        public var tags: [String]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("webhookSecret")
        public var webhookSecret: String?

        public init(
            name: String,
            spec: Datadog.Spec,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            published: Bool? = nil,
            runAs: Datadog.WorkflowRunAs? = nil,
            runAsUserMode: Datadog.WorkflowDataAttributes.RunAsUserMode? = nil,
            sensitivePrivileges: Bool? = nil,
            tags: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            webhookSecret: String? = nil
        ) {
            self.name = name
            self.spec = spec
            self.createdAt = createdAt
            self.description = description
            self.published = published
            self.runAs = runAs
            self.runAsUserMode = runAsUserMode
            self.sensitivePrivileges = sensitivePrivileges
            self.tags = tags
            self.updatedAt = updatedAt
            self.webhookSecret = webhookSecret
        }
    }
}

extension Datadog.WorkflowDataAttributes.RunAsUserMode {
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

extension Datadog.WorkflowDataAttributes {
    public enum RunAsUserMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case owner
        case serviceAccount
        case initiator
        case other(String)
    }
}
