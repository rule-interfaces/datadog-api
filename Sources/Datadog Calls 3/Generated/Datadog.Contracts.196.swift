public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_20
public import Datadog_Types_23

extension Datadog.Path.V2.OnCall.User {
    public struct NotificationChannels: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
    }
}

extension Datadog.Path.V2.OnCall.User {
    public var notificationChannels: Datadog.Path.V2.OnCall.User.NotificationChannels { .init(contract: contract, userId: userId) }
}

extension Datadog.Path.V2.OnCall.User.NotificationChannels {
    public func list() async throws(Datadog.Failure) -> Datadog.ListNotificationChannelsResponse { try await self.contract.v2.onCall.users.notificationChannels.list(userId: self.userId) }

    public func create(data: Datadog.CreateNotificationChannelData) async throws(Datadog.Failure) -> Datadog.NotificationChannel {
        try await self.contract.v2.onCall.users.notificationChannels.create(userId: self.userId, DatadogContracts15.V2.OnCall.Users.NotificationChannels.Request.Create(data: data))
    }
}
