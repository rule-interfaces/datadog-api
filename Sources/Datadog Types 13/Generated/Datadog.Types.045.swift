public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSettings: Hashable, Sendable, JSON.Coded {
        public var privateWidgetShare: Bool?
        public var saml: Datadog.OrganizationSettingsSaml?
        public var samlAutocreateAccessRole: Datadog.OrganizationSettings.SamlAutocreateAccessRole?
        public var samlAutocreateUsersDomains: Datadog.OrganizationSettingsSamlAutocreateUsersDomains?
        public var samlCanBeEnabled: Bool?
        public var samlIdpEndpoint: String?
        public var samlIdpInitiatedLogin: Datadog.OrganizationSettingsSamlIdpInitiatedLogin?
        public var samlIdpMetadataUploaded: Bool?
        public var samlLoginUrl: String?
        public var samlStrictMode: Datadog.OrganizationSettingsSamlStrictMode?

        public init(
            privateWidgetShare: Bool? = nil,
            saml: Datadog.OrganizationSettingsSaml? = nil,
            samlAutocreateAccessRole: Datadog.OrganizationSettings.SamlAutocreateAccessRole? = nil,
            samlAutocreateUsersDomains: Datadog.OrganizationSettingsSamlAutocreateUsersDomains? = nil,
            samlCanBeEnabled: Bool? = nil,
            samlIdpEndpoint: String? = nil,
            samlIdpInitiatedLogin: Datadog.OrganizationSettingsSamlIdpInitiatedLogin? = nil,
            samlIdpMetadataUploaded: Bool? = nil,
            samlLoginUrl: String? = nil,
            samlStrictMode: Datadog.OrganizationSettingsSamlStrictMode? = nil
        ) {
            self.privateWidgetShare = privateWidgetShare
            self.saml = saml
            self.samlAutocreateAccessRole = samlAutocreateAccessRole
            self.samlAutocreateUsersDomains = samlAutocreateUsersDomains
            self.samlCanBeEnabled = samlCanBeEnabled
            self.samlIdpEndpoint = samlIdpEndpoint
            self.samlIdpInitiatedLogin = samlIdpInitiatedLogin
            self.samlIdpMetadataUploaded = samlIdpMetadataUploaded
            self.samlLoginUrl = samlLoginUrl
            self.samlStrictMode = samlStrictMode
        }
    }
}

extension Datadog.OrganizationSettings.SamlAutocreateAccessRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "st": .st
            case "adm": .adm
            case "ro": .ro
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .st: "st"
        case .adm: "adm"
        case .ro: "ro"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Datadog.OrganizationSettings {
    public enum SamlAutocreateAccessRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case st
        case adm
        case ro
        case error
        case other(String)
    }
}
