import Coder_Macros
public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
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

extension DatadogContracts18.V2.Rum.Operations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StrongLinks: StrongLinks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinksListResponse
            func create(_ request: DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.Create) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinkResponse
            func replace(
                rumOperationId: String,
                featureId: String,
                _ request: DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.RUMOperationStrongLinkResponse
            func delete(rumOperationId: String, featureId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks: HTTP.Interface {}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/rum/operations/strong_links"
        HTTP.Query.form(DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.ListQuery.self)
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/rum/operations/strong_links"
        HTTP.Body.json(DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/rum/operations/strong_links"
        \.rumOperationId
        \.featureId
        HTTP.Body.json(DatadogContracts18.V2.Rum.Operations.StrongLinks.Request.Replace.self)
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/rum/operations/strong_links"
        \.rumOperationId
        \.featureId
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks {
    public enum Request {}
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var operationId: String?
        public var featureId: String?
        @Named("page[offset]")
        public var pageOffset: Int64?
        @Named("page[limit]")
        public var pageLimit: Int64?

        public init(operationId: String? = nil, featureId: String? = nil, pageOffset: Int64? = nil, pageLimit: Int64? = nil) {
            self.operationId = operationId
            self.featureId = featureId
            self.pageOffset = pageOffset
            self.pageLimit = pageLimit
        }
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationStrongLinkCreateRequestData

        public init(data: Datadog.RUMOperationStrongLinkCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts18.V2.Rum.Operations.StrongLinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationStrongLinkUpdateRequestData

        public init(data: Datadog.RUMOperationStrongLinkUpdateRequestData) {
            self.data = data
        }
    }
}
