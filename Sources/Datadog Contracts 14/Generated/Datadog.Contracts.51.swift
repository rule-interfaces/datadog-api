public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_4
public import Datadog_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Org: Org.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OrganizationListResponse
            func create(_ request: DatadogContracts14.V1.Org.Request.Create) async throws(Datadog.Failure) -> Datadog.OrganizationCreateResponse
            func get(publicId: String) async throws(Datadog.Failure) -> Datadog.OrganizationResponse
            func update(publicId: String, _ request: DatadogContracts14.V1.Org.Request.Update) async throws(Datadog.Failure) -> Datadog.OrganizationResponse
            func downgrade(publicId: String) async throws(Datadog.Failure) -> Datadog.OrgDowngradedResponse
            func idpMetadata(publicId: String, _ request: DatadogContracts14.V1.Org.Request.IdpMetadata) async throws(Datadog.Failure) -> Datadog.IdpResponse
        }
    }
}

extension DatadogContracts14.V1.Org: HTTP.Interface {}

extension DatadogContracts14.V1.Org.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org"
    }
}

extension DatadogContracts14.V1.Org.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org"
        HTTP.Body.json(DatadogContracts14.V1.Org.Request.Create.self)
    }
}

extension DatadogContracts14.V1.Org.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/org"
        \.publicId
    }
}

extension DatadogContracts14.V1.Org.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/org"
        \.publicId
        HTTP.Body.json(DatadogContracts14.V1.Org.Request.Update.self)
    }
}

extension DatadogContracts14.V1.Org.Downgrade: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org"
        \.publicId
        "downgrade"
    }
}

extension DatadogContracts14.V1.Org.IdpMetadata: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/org"
        \.publicId
        "idp_metadata"
        HTTP.Body.multipart(DatadogContracts14.V1.Org.Request.IdpMetadata.self)
    }
}

extension DatadogContracts14.V1.Org {
    public enum Request {}
}

extension DatadogContracts14.V1.Org.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var billing: Datadog.OrganizationBilling?
        public var subscription: Datadog.OrganizationSubscription?

        public init(name: String, billing: Datadog.OrganizationBilling? = nil, subscription: Datadog.OrganizationSubscription? = nil) {
            self.name = name
            self.billing = billing
            self.subscription = subscription
        }
    }
}

extension DatadogContracts14.V1.Org.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var billing: Datadog.OrganizationBilling?
        public var created: String?
        public var description: String?
        public var name: String?
        public var publicId: String?
        public var settings: Datadog.OrganizationSettings?
        public var subscription: Datadog.OrganizationSubscription?
        public var trial: Bool?

        public init(
            billing: Datadog.OrganizationBilling? = nil,
            created: String? = nil,
            description: String? = nil,
            name: String? = nil,
            publicId: String? = nil,
            settings: Datadog.OrganizationSettings? = nil,
            subscription: Datadog.OrganizationSubscription? = nil,
            trial: Bool? = nil
        ) {
            self.billing = billing
            self.created = created
            self.description = description
            self.name = name
            self.publicId = publicId
            self.settings = settings
            self.subscription = subscription
            self.trial = trial
        }
    }
}

extension DatadogContracts14.V1.Org.Request {
    public struct IdpMetadata: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var idpFile: HTTP.Body.Multipart.File

        public init(idpFile: HTTP.Body.Multipart.File) {
            self.idpFile = idpFile
        }
    }
}

extension DatadogContracts14.V1.Org.Request.IdpMetadata {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let idpFile = files["idp_file"]?.first else { return nil }
        self.init(idpFile: idpFile)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["idp_file"] = [idpFile]
        return parts
    }
}

extension DatadogContracts14.V1.Org.Request.IdpMetadata {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form::Form.Coded {

        public init() {
        }
    }
}
