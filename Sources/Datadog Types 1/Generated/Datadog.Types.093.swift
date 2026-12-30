public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlueprintMetadataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var name: String
        public var slug: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tags: [String]?
        public var tileBackground: String?
        public var tileIconActionFqn: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            name: String,
            slug: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tags: [String]? = nil,
            tileBackground: String? = nil,
            tileIconActionFqn: String? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.name = name
            self.slug = slug
            self.updatedAt = updatedAt
            self.tags = tags
            self.tileBackground = tileBackground
            self.tileIconActionFqn = tileIconActionFqn
        }
    }
}
