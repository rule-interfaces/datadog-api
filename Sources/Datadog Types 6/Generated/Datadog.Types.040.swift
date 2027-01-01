public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var scopes: [String]

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, scopes: [String]) {
            self.expiresAt = expiresAt
            self.name = name
            self.scopes = scopes
        }
    }
}
