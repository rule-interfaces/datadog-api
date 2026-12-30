public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationHandles: OrganizationHandles.Interface, Sendable {
        public protocol Interface {
            func list(organizationBindingId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandlesResponse
            func create(
                organizationBindingId: String,
                _ request: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse
            func get(organizationBindingId: String, handleId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse
            func update(
                organizationBindingId: String,
                handleId: String,
                _ request: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.GoogleChatOrganizationHandleResponse
            func delete(organizationBindingId: String, handleId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "organization-handles"
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "organization-handles"
        HTTP.Body.json(DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "organization-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "organization-handles"
        \.handleId
        HTTP.Body.json(DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "organization-handles"
        \.handleId
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatCreateOrganizationHandleRequestData
        public let type: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create.TypeValue

        public init(data: Datadog.GoogleChatCreateOrganizationHandleRequestData) {
            self.data = data
            self.type = .googleChatOrganizationHandle
        }

        private init(data: Datadog.GoogleChatCreateOrganizationHandleRequestData, type: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatUpdateOrganizationHandleRequestData
        public let type: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update.TypeValue

        public init(data: Datadog.GoogleChatUpdateOrganizationHandleRequestData) {
            self.data = data
            self.type = .googleChatOrganizationHandle
        }

        private init(data: Datadog.GoogleChatUpdateOrganizationHandleRequestData, type: DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatOrganizationHandle = "google-chat-organization-handle"
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChatOrganizationHandle = "google-chat-organization-handle"
    }
}
