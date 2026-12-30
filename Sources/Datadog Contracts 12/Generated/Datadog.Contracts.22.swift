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
    public struct TargetAudiences: TargetAudiences.Interface, Sendable {
        public protocol Interface {
            func list(organizationBindingId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudiencesResponse
            func create(
                organizationBindingId: String,
                _ request: DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse
            func get(organizationBindingId: String, targetAudienceId: String) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse
            func update(
                organizationBindingId: String,
                targetAudienceId: String,
                _ request: DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.GoogleChatTargetAudienceResponse
            func delete(organizationBindingId: String, targetAudienceId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "target-audiences"
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "target-audiences"
        HTTP.Body.json(DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "target-audiences"
        \.targetAudienceId
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "target-audiences"
        \.targetAudienceId
        HTTP.Body.json(DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/google-chat/organizations"
        \.organizationBindingId
        "target-audiences"
        \.targetAudienceId
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatTargetAudienceCreateRequestData

        public init(data: Datadog.GoogleChatTargetAudienceCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.GoogleChat.Organizations.TargetAudiences.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleChatTargetAudienceUpdateRequestData

        public init(data: Datadog.GoogleChatTargetAudienceUpdateRequestData) {
            self.data = data
        }
    }
}
