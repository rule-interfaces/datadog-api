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
    public struct OIDCCloudAuthProviderAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var audiences: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var discoveryType: Datadog.OIDCCloudAuthProviderAttributesResponse.DiscoveryType?
        public var identityClaimName: String?
        public var issuerUrl: String?
        public var jwksUrl: String?
        public var orgUuidClaimName: String?
        public var orgUuidSource: Datadog.OIDCCloudAuthProviderAttributesResponse.OrgUuidSource?
        public var providerName: String?
        public var requiredClaims: [Datadog.OIDCCloudAuthClaimMatcher]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            audiences: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            discoveryType: Datadog.OIDCCloudAuthProviderAttributesResponse.DiscoveryType? = nil,
            identityClaimName: String? = nil,
            issuerUrl: String? = nil,
            jwksUrl: String? = nil,
            orgUuidClaimName: String? = nil,
            orgUuidSource: Datadog.OIDCCloudAuthProviderAttributesResponse.OrgUuidSource? = nil,
            providerName: String? = nil,
            requiredClaims: [Datadog.OIDCCloudAuthClaimMatcher]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.audiences = audiences
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.discoveryType = discoveryType
            self.identityClaimName = identityClaimName
            self.issuerUrl = issuerUrl
            self.jwksUrl = jwksUrl
            self.orgUuidClaimName = orgUuidClaimName
            self.orgUuidSource = orgUuidSource
            self.providerName = providerName
            self.requiredClaims = requiredClaims
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Datadog.OIDCCloudAuthProviderAttributesResponse.DiscoveryType {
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

extension Datadog.OIDCCloudAuthProviderAttributesResponse.OrgUuidSource {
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

extension Datadog.OIDCCloudAuthProviderAttributesResponse {
    public enum DiscoveryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidcDiscovery
        case directJwks
        case other(String)
    }
}

extension Datadog.OIDCCloudAuthProviderAttributesResponse {
    public enum OrgUuidSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ddOrgUuid
        case aud
        case other(String)
    }
}
