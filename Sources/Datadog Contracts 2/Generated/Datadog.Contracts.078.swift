import Coder_Macros
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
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

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagDescriptions: TagDescriptions.Interface, Sendable {
        public protocol Interface {
            var generate: DatadogContracts2.V2.Cost.TagDescriptions.Generate { get }
            func list(_ query: DatadogContracts2.V2.Cost.TagDescriptions.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.CostTagDescriptionsResponse
            func get(tagKey: String, _ query: DatadogContracts2.V2.Cost.TagDescriptions.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CostTagDescriptionResponse
            func replace(tagKey: String, _ request: DatadogContracts2.V2.Cost.TagDescriptions.Request.Replace) async throws(Datadog.Failure)
            func delete(tagKey: String, _ query: DatadogContracts2.V2.Cost.TagDescriptions.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.TagDescriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_descriptions"
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagDescriptions.Request.ListQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/tag_descriptions"
        \.tagKey
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagDescriptions.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/cost/tag_descriptions"
        \.tagKey
        HTTP.Body.json(DatadogContracts2.V2.Cost.TagDescriptions.Request.Replace.self)
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/tag_descriptions"
        \.tagKey
        HTTP.Query.form(DatadogContracts2.V2.Cost.TagDescriptions.Request.DeleteQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[cloud]")
        public var filterCloud: String?

        public init(filterCloud: String? = nil) {
            self.filterCloud = filterCloud
        }
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[cloud]")
        public var filterCloud: String?

        public init(filterCloud: String? = nil) {
            self.filterCloud = filterCloud
        }
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CostTagDescriptionUpsertRequestData

        public init(data: Datadog.CostTagDescriptionUpsertRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Cost.TagDescriptions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var cloud: String?

        public init(cloud: String? = nil) {
            self.cloud = cloud
        }
    }
}
