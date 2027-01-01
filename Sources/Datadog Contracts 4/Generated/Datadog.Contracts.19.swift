public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Folders.Items.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parent: Parent.Interface, Sendable {
        public protocol Interface {
            func create(item: String, _ request: DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request.Create) async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse
            func update(item: String, _ request: DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request.Update) async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse
            func delete(item: String) async throws(Datadog.Failure) -> Datadog.FolderItemParentResponse
        }
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent: HTTP.Interface {}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/folders/items"
        \.item
        "relationships/parent"
        HTTP.Body.json(DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request.Create.self)
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/folders/items"
        \.item
        "relationships/parent"
        HTTP.Body.json(DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/folders/items"
        \.item
        "relationships/parent"
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent {
    public enum Request {}
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderResourceIdentifier

        public init(data: Datadog.FolderResourceIdentifier) {
            self.data = data
        }
    }
}

extension DatadogContracts4.V2.Folders.Items.Relationships.Parent.Request {
    @Coded(keys: .snake)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderNullableResourceIdentifier?

        public init(data: Datadog.FolderNullableResourceIdentifier? = nil) {
            self.data = data
        }
    }
}
