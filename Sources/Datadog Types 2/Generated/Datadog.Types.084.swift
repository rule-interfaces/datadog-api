public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatastoreDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var creatorUserId: Int64?
        public var creatorUserUuid: String?
        public var description: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var orgId: Int64?
        public var primaryColumnName: String?
        public var primaryKeyGenerationStrategy: Datadog.DatastoreDataAttributes.PrimaryKeyGenerationStrategy?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            creatorUserId: Int64? = nil,
            creatorUserUuid: String? = nil,
            description: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            orgId: Int64? = nil,
            primaryColumnName: String? = nil,
            primaryKeyGenerationStrategy: Datadog.DatastoreDataAttributes.PrimaryKeyGenerationStrategy? = nil
        ) {
            self.createdAt = createdAt
            self.creatorUserId = creatorUserId
            self.creatorUserUuid = creatorUserUuid
            self.description = description
            self.modifiedAt = modifiedAt
            self.name = name
            self.orgId = orgId
            self.primaryColumnName = primaryColumnName
            self.primaryKeyGenerationStrategy = primaryKeyGenerationStrategy
        }
    }
}

extension Datadog.DatastoreDataAttributes.PrimaryKeyGenerationStrategy {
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

extension Datadog.DatastoreDataAttributes {
    public enum PrimaryKeyGenerationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case uuid
        case other(String)
    }
}
