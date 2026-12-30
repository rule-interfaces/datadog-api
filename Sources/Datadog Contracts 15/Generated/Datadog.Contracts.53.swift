public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts15.V2.OnCall.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationChannels: NotificationChannels.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Datadog.Failure) -> Datadog.ListNotificationChannelsResponse
            func create(userId: String, _ request: DatadogContracts15.V2.OnCall.Users.NotificationChannels.Request.Create) async throws(Datadog.Failure) -> Datadog.NotificationChannel
            func get(userId: String, channelId: String) async throws(Datadog.Failure) -> Datadog.NotificationChannel
            func delete(userId: String, channelId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels: HTTP.Interface {}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/users"
        \.userId
        "notification-channels"
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/on-call/users"
        \.userId
        "notification-channels"
        HTTP.Body.json(DatadogContracts15.V2.OnCall.Users.NotificationChannels.Request.Create.self)
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/on-call/users"
        \.userId
        "notification-channels"
        \.channelId
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/on-call/users"
        \.userId
        "notification-channels"
        \.channelId
    }
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels {
    public enum Request {}
}

extension DatadogContracts15.V2.OnCall.Users.NotificationChannels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateNotificationChannelData

        public init(data: Datadog.CreateNotificationChannelData) {
            self.data = data
        }
    }
}
