public import Datadog_Types
public import Datadog_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateNewExternalId: GenerateNewExternalId.Interface, Sendable {
        public protocol Interface {
            func update(_ request: DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Request.Update) async throws(Datadog.Failure) -> Datadog.AWSAccountCreateResponse
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/aws/generate_new_external_id"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String?
        public var accountId: String?
        public var accountSpecificNamespaceRules: [String: Bool]?
        public var cspmResourceCollectionEnabled: Bool?
        public var excludedRegions: [String]?
        public var extendedResourceCollectionEnabled: Bool?
        public var filterTags: [String]?
        public var hostTags: [String]?
        public var metricsCollectionEnabled: Bool?
        public var resourceCollectionEnabled: Bool?
        public var roleName: String?
        public var secretAccessKey: String?

        public init(
            accessKeyId: String? = nil,
            accountId: String? = nil,
            accountSpecificNamespaceRules: [String: Bool]? = nil,
            cspmResourceCollectionEnabled: Bool? = nil,
            excludedRegions: [String]? = nil,
            extendedResourceCollectionEnabled: Bool? = nil,
            filterTags: [String]? = nil,
            hostTags: [String]? = nil,
            metricsCollectionEnabled: Bool? = nil,
            resourceCollectionEnabled: Bool? = nil,
            roleName: String? = nil,
            secretAccessKey: String? = nil
        ) {
            self.accessKeyId = accessKeyId
            self.accountId = accountId
            self.accountSpecificNamespaceRules = accountSpecificNamespaceRules
            self.cspmResourceCollectionEnabled = cspmResourceCollectionEnabled
            self.excludedRegions = excludedRegions
            self.extendedResourceCollectionEnabled = extendedResourceCollectionEnabled
            self.filterTags = filterTags
            self.hostTags = hostTags
            self.metricsCollectionEnabled = metricsCollectionEnabled
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.roleName = roleName
            self.secretAccessKey = secretAccessKey
        }
    }
}
