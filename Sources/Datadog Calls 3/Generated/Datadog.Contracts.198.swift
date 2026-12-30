public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_23

extension Datadog.Path.V2.OnCall.User {
    public struct NotificationChannel: Sendable {
        package let contract: DatadogContracts.API
        package let userId: String
        package let channelId: String
    }
}

extension Datadog.Path.V2.OnCall.User {
    public func notificationChannel(_ channelId: String) -> Datadog.Path.V2.OnCall.User.NotificationChannel { .init(contract: contract, userId: userId, channelId: channelId) }
}

extension Datadog.Path.V2.OnCall.User.NotificationChannel {
    public func get() async throws(Datadog.Failure) -> Datadog.NotificationChannel { try await self.contract.v2.onCall.users.notificationChannels.get(userId: self.userId, channelId: self.channelId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.onCall.users.notificationChannels.delete(userId: self.userId, channelId: self.channelId) }
}
