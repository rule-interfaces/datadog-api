public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SensitiveDataScanner.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Create) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerCreateGroupResponse
            func update(
                groupId: String,
                _ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGroupUpdateResponse
            func delete(
                groupId: String,
                _ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Delete
            ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGroupDeleteResponse
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups: HTTP.Interface {}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sensitive-data-scanner/config/groups"
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sensitive-data-scanner/config/groups"
        \.groupId
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sensitive-data-scanner/config/groups"
        \.groupId
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request.Delete.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups {
    public enum Request {}
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerGroupCreate?
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly?

        public init(data: Datadog.SensitiveDataScannerGroupCreate? = nil, meta: Datadog.SensitiveDataScannerMetaVersionOnly? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerGroupUpdate
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(data: Datadog.SensitiveDataScannerGroupUpdate, meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.meta = meta
        }
    }
}
