public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthScopesRestrictionResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OAuthScopesRestrictionResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OAuthScopesRestrictionResponseData.TypeValue

        public init(attributes: Datadog.OAuthScopesRestrictionResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .scopesRestriction
        }

        private init(attributes: Datadog.OAuthScopesRestrictionResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OAuthScopesRestrictionResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OAuthScopesRestrictionResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OAuthScopesRestrictionResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scopesRestriction = "scopes_restriction"
    }
}
