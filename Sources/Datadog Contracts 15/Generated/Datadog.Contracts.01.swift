public import Datadog_Types
public import Datadog_Types_3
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

extension DatadogContracts15.V1.Tags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hosts: Hosts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts15.V1.Tags.Hosts.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.TagToHosts
            func get(hostName: String, _ query: DatadogContracts15.V1.Tags.Hosts.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.HostTags
            func update(
                hostName: String,
                _ query: DatadogContracts15.V1.Tags.Hosts.Request.UpdateQuery,
                _ request: DatadogContracts15.V1.Tags.Hosts.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.HostTags
            func replace(
                hostName: String,
                _ query: DatadogContracts15.V1.Tags.Hosts.Request.ReplaceQuery,
                _ request: DatadogContracts15.V1.Tags.Hosts.Request.Replace
            ) async throws(Datadog.Failure) -> Datadog.HostTags
            func delete(hostName: String, _ query: DatadogContracts15.V1.Tags.Hosts.Request.DeleteQuery) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts: HTTP.Interface {}

extension DatadogContracts15.V1.Tags.Hosts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/tags/hosts"
        HTTP.Query.form(DatadogContracts15.V1.Tags.Hosts.Request.ListQuery.self)
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/tags/hosts"
        \.hostName
        HTTP.Query.form(DatadogContracts15.V1.Tags.Hosts.Request.GetQuery.self)
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/tags/hosts"
        \.hostName
        HTTP.Query.form(DatadogContracts15.V1.Tags.Hosts.Request.UpdateQuery.self)
        HTTP.Body.json(DatadogContracts15.V1.Tags.Hosts.Request.Update.self)
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/tags/hosts"
        \.hostName
        HTTP.Query.form(DatadogContracts15.V1.Tags.Hosts.Request.ReplaceQuery.self)
        HTTP.Body.json(DatadogContracts15.V1.Tags.Hosts.Request.Replace.self)
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/tags/hosts"
        \.hostName
        HTTP.Query.form(DatadogContracts15.V1.Tags.Hosts.Request.DeleteQuery.self)
    }
}

extension DatadogContracts15.V1.Tags.Hosts {
    public enum Request {}
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var tags: [String]?

        public init(host: String? = nil, tags: [String]? = nil) {
            self.host = host
            self.tags = tags
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var tags: [String]?

        public init(host: String? = nil, tags: [String]? = nil) {
            self.host = host
            self.tags = tags
        }
    }
}

extension DatadogContracts15.V1.Tags.Hosts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var source: String?

        public init(source: String? = nil) {
            self.source = source
        }
    }
}
