public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullPersonalAccessTokenAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var key: String?
        public var name: String?
        public var publicPortion: String?
        public var scopes: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            key: String? = nil,
            name: String? = nil,
            publicPortion: String? = nil,
            scopes: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.key = key
            self.name = name
            self.publicPortion = publicPortion
            self.scopes = scopes
        }
    }
}
