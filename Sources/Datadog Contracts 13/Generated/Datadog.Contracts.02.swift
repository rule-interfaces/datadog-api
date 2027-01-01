import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts13.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sync: Sync.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery) async throws(Datadog.Failure) -> Datadog.TeamSyncResponse
            func callAsFunction(_ request: DatadogContracts13.V2.Team.Sync.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension DatadogContracts13.V2.Team.Sync: HTTP.Interface {}

extension DatadogContracts13.V2.Team.Sync.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team/sync"
        HTTP.Query.form(DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery.self)
    }
}

extension DatadogContracts13.V2.Team.Sync.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/team/sync"
        HTTP.Body.json(DatadogContracts13.V2.Team.Sync.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Datadog.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts13.V2.Team.Sync {
    public enum RequestValues {}
}

extension DatadogContracts13.V2.Team.Sync.RequestValues {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[source]")
        public var filterSource: DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery.FilterSource

        public init(filterSource: DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery.FilterSource) {
            self.filterSource = filterSource
        }
    }
}

extension DatadogContracts13.V2.Team.Sync.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamSyncData

        public init(data: Datadog.TeamSyncData) {
            self.data = data
        }
    }
}

extension DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery.FilterSource {
    public var description: String { rawValue }
}

extension DatadogContracts13.V2.Team.Sync.RequestValues.ListQuery {
    public enum FilterSource: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case github
        case servicenow
    }
}
