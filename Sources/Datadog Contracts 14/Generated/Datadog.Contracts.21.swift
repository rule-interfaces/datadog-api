public import Coder
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts14.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gcp: Gcp.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> [Datadog.GCPAccount]
            func create(_ request: DatadogContracts14.V1.Integration.Gcp.Request.Create) async throws(Datadog.Failure) -> JSON
            func update(_ request: DatadogContracts14.V1.Integration.Gcp.Request.Update) async throws(Datadog.Failure) -> JSON
            func delete(_ request: DatadogContracts14.V1.Integration.Gcp.Request.Delete) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts14.V1.Integration.Gcp: HTTP.Interface {}

extension DatadogContracts14.V1.Integration.Gcp.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/gcp"
    }
}

extension DatadogContracts14.V1.Integration.Gcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/gcp"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Gcp.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Integration.Gcp.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/gcp"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Gcp.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Integration.Gcp.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/gcp"
        HTTP.Body.json(DatadogContracts14.V1.Integration.Gcp.Request.Delete.self)
    }
}

extension DatadogContracts14.V1.Integration.Gcp {
    public enum Request {}
}

extension DatadogContracts14.V1.Integration.Gcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var authProviderX509CertUrl: String?
        public var authUri: String?
        public var automute: Bool?
        public var clientEmail: String?
        public var clientId: String?
        public var clientX509CertUrl: String?
        public var cloudRunRevisionFilters: [String]?
        public var errors: [String]?
        public var hostFilters: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isCspmEnabled: Bool?
        public var isResourceChangeCollectionEnabled: Bool?
        public var isSecurityCommandCenterEnabled: Bool?
        public var monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]?
        public var privateKey: String?
        public var privateKeyId: String?
        public var projectId: String?
        public var resourceCollectionEnabled: Bool?
        public var tokenUri: String?
        public var type: String?

        public init(
            authProviderX509CertUrl: String? = nil,
            authUri: String? = nil,
            automute: Bool? = nil,
            clientEmail: String? = nil,
            clientId: String? = nil,
            clientX509CertUrl: String? = nil,
            cloudRunRevisionFilters: [String]? = nil,
            errors: [String]? = nil,
            hostFilters: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isCspmEnabled: Bool? = nil,
            isResourceChangeCollectionEnabled: Bool? = nil,
            isSecurityCommandCenterEnabled: Bool? = nil,
            monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
            privateKey: String? = nil,
            privateKeyId: String? = nil,
            projectId: String? = nil,
            resourceCollectionEnabled: Bool? = nil,
            tokenUri: String? = nil,
            type: String? = nil
        ) {
            self.authProviderX509CertUrl = authProviderX509CertUrl
            self.authUri = authUri
            self.automute = automute
            self.clientEmail = clientEmail
            self.clientId = clientId
            self.clientX509CertUrl = clientX509CertUrl
            self.cloudRunRevisionFilters = cloudRunRevisionFilters
            self.errors = errors
            self.hostFilters = hostFilters
            self.id = id
            self.isCspmEnabled = isCspmEnabled
            self.isResourceChangeCollectionEnabled = isResourceChangeCollectionEnabled
            self.isSecurityCommandCenterEnabled = isSecurityCommandCenterEnabled
            self.monitoredResourceConfigs = monitoredResourceConfigs
            self.privateKey = privateKey
            self.privateKeyId = privateKeyId
            self.projectId = projectId
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.tokenUri = tokenUri
            self.type = type
        }
    }
}

extension DatadogContracts14.V1.Integration.Gcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var authProviderX509CertUrl: String?
        public var authUri: String?
        public var automute: Bool?
        public var clientEmail: String?
        public var clientId: String?
        public var clientX509CertUrl: String?
        public var cloudRunRevisionFilters: [String]?
        public var errors: [String]?
        public var hostFilters: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isCspmEnabled: Bool?
        public var isResourceChangeCollectionEnabled: Bool?
        public var isSecurityCommandCenterEnabled: Bool?
        public var monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]?
        public var privateKey: String?
        public var privateKeyId: String?
        public var projectId: String?
        public var resourceCollectionEnabled: Bool?
        public var tokenUri: String?
        public var type: String?

        public init(
            authProviderX509CertUrl: String? = nil,
            authUri: String? = nil,
            automute: Bool? = nil,
            clientEmail: String? = nil,
            clientId: String? = nil,
            clientX509CertUrl: String? = nil,
            cloudRunRevisionFilters: [String]? = nil,
            errors: [String]? = nil,
            hostFilters: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isCspmEnabled: Bool? = nil,
            isResourceChangeCollectionEnabled: Bool? = nil,
            isSecurityCommandCenterEnabled: Bool? = nil,
            monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
            privateKey: String? = nil,
            privateKeyId: String? = nil,
            projectId: String? = nil,
            resourceCollectionEnabled: Bool? = nil,
            tokenUri: String? = nil,
            type: String? = nil
        ) {
            self.authProviderX509CertUrl = authProviderX509CertUrl
            self.authUri = authUri
            self.automute = automute
            self.clientEmail = clientEmail
            self.clientId = clientId
            self.clientX509CertUrl = clientX509CertUrl
            self.cloudRunRevisionFilters = cloudRunRevisionFilters
            self.errors = errors
            self.hostFilters = hostFilters
            self.id = id
            self.isCspmEnabled = isCspmEnabled
            self.isResourceChangeCollectionEnabled = isResourceChangeCollectionEnabled
            self.isSecurityCommandCenterEnabled = isSecurityCommandCenterEnabled
            self.monitoredResourceConfigs = monitoredResourceConfigs
            self.privateKey = privateKey
            self.privateKeyId = privateKeyId
            self.projectId = projectId
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.tokenUri = tokenUri
            self.type = type
        }
    }
}

extension DatadogContracts14.V1.Integration.Gcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var authProviderX509CertUrl: String?
        public var authUri: String?
        public var automute: Bool?
        public var clientEmail: String?
        public var clientId: String?
        public var clientX509CertUrl: String?
        public var cloudRunRevisionFilters: [String]?
        public var errors: [String]?
        public var hostFilters: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isCspmEnabled: Bool?
        public var isResourceChangeCollectionEnabled: Bool?
        public var isSecurityCommandCenterEnabled: Bool?
        public var monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]?
        public var privateKey: String?
        public var privateKeyId: String?
        public var projectId: String?
        public var resourceCollectionEnabled: Bool?
        public var tokenUri: String?
        public var type: String?

        public init(
            authProviderX509CertUrl: String? = nil,
            authUri: String? = nil,
            automute: Bool? = nil,
            clientEmail: String? = nil,
            clientId: String? = nil,
            clientX509CertUrl: String? = nil,
            cloudRunRevisionFilters: [String]? = nil,
            errors: [String]? = nil,
            hostFilters: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isCspmEnabled: Bool? = nil,
            isResourceChangeCollectionEnabled: Bool? = nil,
            isSecurityCommandCenterEnabled: Bool? = nil,
            monitoredResourceConfigs: [Datadog.GCPMonitoredResourceConfig]? = nil,
            privateKey: String? = nil,
            privateKeyId: String? = nil,
            projectId: String? = nil,
            resourceCollectionEnabled: Bool? = nil,
            tokenUri: String? = nil,
            type: String? = nil
        ) {
            self.authProviderX509CertUrl = authProviderX509CertUrl
            self.authUri = authUri
            self.automute = automute
            self.clientEmail = clientEmail
            self.clientId = clientId
            self.clientX509CertUrl = clientX509CertUrl
            self.cloudRunRevisionFilters = cloudRunRevisionFilters
            self.errors = errors
            self.hostFilters = hostFilters
            self.id = id
            self.isCspmEnabled = isCspmEnabled
            self.isResourceChangeCollectionEnabled = isResourceChangeCollectionEnabled
            self.isSecurityCommandCenterEnabled = isSecurityCommandCenterEnabled
            self.monitoredResourceConfigs = monitoredResourceConfigs
            self.privateKey = privateKey
            self.privateKeyId = privateKeyId
            self.projectId = projectId
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.tokenUri = tokenUri
            self.type = type
        }
    }
}
