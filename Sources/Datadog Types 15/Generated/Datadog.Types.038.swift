public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOAuthScopesRestrictionData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpsertOAuthScopesRestrictionData.TypeValue
        public var attributes: Datadog.UpsertOAuthScopesRestrictionDataAttributes?

        public init(attributes: Datadog.UpsertOAuthScopesRestrictionDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .upsertScopesRestriction
        }

        private init(type: Datadog.UpsertOAuthScopesRestrictionData.TypeValue, attributes: Datadog.UpsertOAuthScopesRestrictionDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpsertOAuthScopesRestrictionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpsertOAuthScopesRestrictionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upsertScopesRestriction = "upsert_scopes_restriction"
    }
}
