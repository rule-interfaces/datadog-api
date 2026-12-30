public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var custom: Bool?
        public var description: String?
        public var enabled: Bool?
        public var level: Int32?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var owner: String?
        public var scopeQuery: String?
        public var scorecardName: String?

        public init(
            category: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            custom: Bool? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            level: Int32? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            owner: String? = nil,
            scopeQuery: String? = nil,
            scorecardName: String? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.custom = custom
            self.description = description
            self.enabled = enabled
            self.level = level
            self.modifiedAt = modifiedAt
            self.name = name
            self.owner = owner
            self.scopeQuery = scopeQuery
            self.scorecardName = scorecardName
        }
    }
}
