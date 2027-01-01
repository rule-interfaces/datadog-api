import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_8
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

extension DatadogContracts13.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Team.Connections.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamConnectionsResponse
            func create(_ request: DatadogContracts13.V2.Team.Connections.Request.Create) async throws(Datadog.Failure) -> Datadog.TeamConnectionsResponse
            func delete(_ request: DatadogContracts13.V2.Team.Connections.Request.Delete) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts13.V2.Team.Connections: HTTP.Interface {}

extension DatadogContracts13.V2.Team.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team/connections"
        HTTP.Query.form(DatadogContracts13.V2.Team.Connections.Request.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Team.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team/connections"
        HTTP.Body.json(DatadogContracts13.V2.Team.Connections.Request.Create.self)
    }
}

extension DatadogContracts13.V2.Team.Connections.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/team/connections"
        HTTP.Body.json(DatadogContracts13.V2.Team.Connections.Request.Delete.self)
    }
}

extension DatadogContracts13.V2.Team.Connections {
    public enum Request {}
}

extension DatadogContracts13.V2.Team.Connections.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("page[size]")
        public var pageSize: Int64?
        @Named("page[number]")
        public var pageNumber: Int64?
        @Named("filter[sources]")
        public var filterSources: Datadog.Joined<String>?
        @Named("filter[team_ids]")
        public var filterTeamIds: Datadog.Joined<String>?
        @Named("filter[connected_team_ids]")
        public var filterConnectedTeamIds: Datadog.Joined<String>?
        @Named("filter[connection_ids]")
        public var filterConnectionIds: Datadog.Joined<String>?

        public init(
            pageSize: Int64? = nil,
            pageNumber: Int64? = nil,
            filterSources: Datadog.Joined<String>? = nil,
            filterTeamIds: Datadog.Joined<String>? = nil,
            filterConnectedTeamIds: Datadog.Joined<String>? = nil,
            filterConnectionIds: Datadog.Joined<String>? = nil
        ) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.filterSources = filterSources
            self.filterTeamIds = filterTeamIds
            self.filterConnectedTeamIds = filterConnectedTeamIds
            self.filterConnectionIds = filterConnectionIds
        }
    }
}

extension DatadogContracts13.V2.Team.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamConnectionCreateData]

        public init(data: [Datadog.TeamConnectionCreateData]) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Team.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamConnectionDeleteRequestDataItem]

        public init(data: [Datadog.TeamConnectionDeleteRequestDataItem]) {
            self.data = data
        }
    }
}
