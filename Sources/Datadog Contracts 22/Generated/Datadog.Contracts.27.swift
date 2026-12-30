public import Datadog_Types
public import Datadog_Types_1
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            var availableNamespaceRules: DatadogContracts22.V1.Integration.Aws.AvailableNamespaceRules { get }
            var eventBridge: DatadogContracts22.V1.Integration.Aws.EventBridge { get }
            var filtering: DatadogContracts22.V1.Integration.Aws.Filtering { get }
            var generateNewExternalId: DatadogContracts22.V1.Integration.Aws.GenerateNewExternalId { get }
            var logs: DatadogContracts22.V1.Integration.Aws.Logs { get }
            func list(_ query: DatadogContracts22.V1.Integration.Aws.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AWSAccountListResponse
            func create(_ request: DatadogContracts22.V1.Integration.Aws.Request.Create) async throws(Datadog.Failure) -> Datadog.AWSAccountCreateResponse
            func update(_ query: DatadogContracts22.V1.Integration.Aws.Request.UpdateQuery, _ request: DatadogContracts22.V1.Integration.Aws.Request.Update) async throws(Datadog.Failure) -> JSON
            func delete(_ request: DatadogContracts22.V1.Integration.Aws.Request.Delete) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Aws.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws"
        HTTP.Query.form(DatadogContracts22.V1.Integration.Aws.Request.ListQuery.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/integration/aws"
        HTTP.Query.form(DatadogContracts22.V1.Integration.Aws.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/aws"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.Request.Delete.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Aws.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountId: String?
        public var roleName: String?
        public var accessKeyId: String?

        public init(accountId: String? = nil, roleName: String? = nil, accessKeyId: String? = nil) {
            self.accountId = accountId
            self.roleName = roleName
            self.accessKeyId = accessKeyId
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension DatadogContracts22.V1.Integration.Aws.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountId: String?
        public var roleName: String?
        public var accessKeyId: String?

        public init(accountId: String? = nil, roleName: String? = nil, accessKeyId: String? = nil) {
            self.accountId = accountId
            self.roleName = roleName
            self.accessKeyId = accessKeyId
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Request {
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

extension DatadogContracts22.V1.Integration.Aws.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String?
        public var accountId: String?
        public var roleName: String?

        public init(accessKeyId: String? = nil, accountId: String? = nil, roleName: String? = nil) {
            self.accessKeyId = accessKeyId
            self.accountId = accountId
            self.roleName = roleName
        }
    }
}
