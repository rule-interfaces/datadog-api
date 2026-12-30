public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Datadog.PlaylistDataAttributesCreatedBy?
        public var description: String?
        public var sessionCount: Int64?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Datadog.PlaylistDataAttributesCreatedBy? = nil,
            description: String? = nil,
            sessionCount: Int64? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.sessionCount = sessionCount
            self.updatedAt = updatedAt
        }
    }
}
