public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectAttributes: Hashable, Sendable, JSON.Coded {
        public var artifactStorageLocation: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var isStarred: Bool
        public var name: String
        public var tags: [Datadog.ModelLabTag]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalUrl: String?
        public var ownerId: String?
        public var ownerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            artifactStorageLocation: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            isStarred: Bool,
            name: String,
            tags: [Datadog.ModelLabTag],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalUrl: String? = nil,
            ownerId: String? = nil,
            ownerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.artifactStorageLocation = artifactStorageLocation
            self.createdAt = createdAt
            self.description = description
            self.isStarred = isStarred
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.deletedAt = deletedAt
            self.externalUrl = externalUrl
            self.ownerId = ownerId
            self.ownerIds = ownerIds
        }
    }
}
