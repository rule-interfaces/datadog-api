public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthProviderCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var audiences: [String]
        public var discoveryType: Datadog.OIDCCloudAuthProviderCreateAttributes.DiscoveryType
        public var issuerUrl: String
        public var providerName: String
        public var identityClaimName: String?
        public var jwksUrl: String?
        public var orgUuidClaimName: String?
        public var orgUuidSource: Datadog.OIDCCloudAuthProviderCreateAttributes.OrgUuidSource?
        public var requiredClaims: [Datadog.OIDCCloudAuthClaimMatcherCreate]?

        public init(
            audiences: [String],
            discoveryType: Datadog.OIDCCloudAuthProviderCreateAttributes.DiscoveryType,
            issuerUrl: String,
            providerName: String,
            identityClaimName: String? = nil,
            jwksUrl: String? = nil,
            orgUuidClaimName: String? = nil,
            orgUuidSource: Datadog.OIDCCloudAuthProviderCreateAttributes.OrgUuidSource? = nil,
            requiredClaims: [Datadog.OIDCCloudAuthClaimMatcherCreate]? = nil
        ) {
            self.audiences = audiences
            self.discoveryType = discoveryType
            self.issuerUrl = issuerUrl
            self.providerName = providerName
            self.identityClaimName = identityClaimName
            self.jwksUrl = jwksUrl
            self.orgUuidClaimName = orgUuidClaimName
            self.orgUuidSource = orgUuidSource
            self.requiredClaims = requiredClaims
        }
    }
}

extension Datadog.OIDCCloudAuthProviderCreateAttributes.DiscoveryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc_discovery": .oidcDiscovery
            case "direct_jwks": .directJwks
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidcDiscovery: "oidc_discovery"
        case .directJwks: "direct_jwks"
        case .other(let value): value
        }
    }
}

extension Datadog.OIDCCloudAuthProviderCreateAttributes.OrgUuidSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dd_org_uuid": .ddOrgUuid
            case "aud": .aud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ddOrgUuid: "dd_org_uuid"
        case .aud: "aud"
        case .other(let value): value
        }
    }
}

extension Datadog.OIDCCloudAuthProviderCreateAttributes {
    public enum DiscoveryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidcDiscovery
        case directJwks
        case other(String)
    }
}

extension Datadog.OIDCCloudAuthProviderCreateAttributes {
    public enum OrgUuidSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddOrgUuid
        case aud
        case other(String)
    }
}
