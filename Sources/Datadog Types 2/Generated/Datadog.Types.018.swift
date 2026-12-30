public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppsDatastoreRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var primaryColumnName: String
        public var description: String?
        public var orgAccess: Datadog.CreateAppsDatastoreRequestDataAttributes.OrgAccess?
        public var primaryKeyGenerationStrategy: Datadog.CreateAppsDatastoreRequestDataAttributes.PrimaryKeyGenerationStrategy?

        public init(
            name: String,
            primaryColumnName: String,
            description: String? = nil,
            orgAccess: Datadog.CreateAppsDatastoreRequestDataAttributes.OrgAccess? = nil,
            primaryKeyGenerationStrategy: Datadog.CreateAppsDatastoreRequestDataAttributes.PrimaryKeyGenerationStrategy? = nil
        ) {
            self.name = name
            self.primaryColumnName = primaryColumnName
            self.description = description
            self.orgAccess = orgAccess
            self.primaryKeyGenerationStrategy = primaryKeyGenerationStrategy
        }
    }
}

extension Datadog.CreateAppsDatastoreRequestDataAttributes.OrgAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contributor": .contributor
            case "viewer": .viewer
            case "manager": .manager
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contributor: "contributor"
        case .viewer: "viewer"
        case .manager: "manager"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateAppsDatastoreRequestDataAttributes.PrimaryKeyGenerationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "uuid": .uuid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .uuid: "uuid"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateAppsDatastoreRequestDataAttributes {
    public enum OrgAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contributor
        case viewer
        case manager
        case other(String)
    }
}

extension Datadog.CreateAppsDatastoreRequestDataAttributes {
    public enum PrimaryKeyGenerationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case uuid
        case other(String)
    }
}
