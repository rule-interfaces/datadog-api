public import Coder
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_24
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts9.V2.Folders.Relationships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(
                folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts9.V2.Folders.Relationships.Items.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse
            func delete(
                folderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts9.V2.Folders.Relationships.Items.Request.Delete
            ) async throws(Datadog.Failure) -> Datadog.FolderDetailResponse
        }
    }
}

extension DatadogContracts9.V2.Folders.Relationships.Items: HTTP.Interface {}

extension DatadogContracts9.V2.Folders.Relationships.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "relationships/items"
        HTTP.Body.json(DatadogContracts9.V2.Folders.Relationships.Items.Request.Create.self)
    }
}

extension DatadogContracts9.V2.Folders.Relationships.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/folders"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "relationships/items"
        HTTP.Body.json(DatadogContracts9.V2.Folders.Relationships.Items.Request.Delete.self)
    }
}

extension DatadogContracts9.V2.Folders.Relationships.Items {
    public enum Request {}
}

extension DatadogContracts9.V2.Folders.Relationships.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FolderItemResourceIdentifier]

        public init(data: [Datadog.FolderItemResourceIdentifier]) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Folders.Relationships.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FolderItemResourceIdentifier]

        public init(data: [Datadog.FolderItemResourceIdentifier]) {
            self.data = data
        }
    }
}
