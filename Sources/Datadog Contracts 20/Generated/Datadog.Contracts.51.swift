public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String) async throws(Datadog.Failure) -> Datadog.TeamLinksResponse
            func create(teamId: String, _ request: DatadogContracts20.V2.Team.Links.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamLinkResponse
            func get(teamId: String, linkId: String) async throws(Datadog.Failure) -> Datadog.TeamLinkResponse
            func update(teamId: String, linkId: String, _ request: DatadogContracts20.V2.Team.Links.Request.Update) async throws(Datadog.Failure) -> Datadog.TeamLinkResponse
            func delete(teamId: String, linkId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts20.V2.Team.Links: HTTP.Interface {}

extension DatadogContracts20.V2.Team.Links.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "links"
    }
}

extension DatadogContracts20.V2.Team.Links.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team"
        \.teamId
        "links"
        HTTP.Body.json(DatadogContracts20.V2.Team.Links.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Team.Links.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "links"
        \.linkId
    }
}

extension DatadogContracts20.V2.Team.Links.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/team"
        \.teamId
        "links"
        \.linkId
        HTTP.Body.json(DatadogContracts20.V2.Team.Links.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Team.Links.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team"
        \.teamId
        "links"
        \.linkId
    }
}

extension DatadogContracts20.V2.Team.Links {
    public enum Request {}
}

extension DatadogContracts20.V2.Team.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamLinkCreate

        public init(data: Datadog.TeamLinkCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts20.V2.Team.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamLinkCreate

        public init(data: Datadog.TeamLinkCreate) {
            self.data = data
        }
    }
}
