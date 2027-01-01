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
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Create) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerCreateRuleResponse
            func update(
                ruleId: String,
                _ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerRuleUpdateResponse
            func delete(
                ruleId: String,
                _ request: DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Delete
            ) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerRuleDeleteResponse
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules: HTTP.Interface {}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sensitive-data-scanner/config/rules"
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sensitive-data-scanner/config/rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/sensitive-data-scanner/config/rules"
        \.ruleId
        HTTP.Body.json(DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request.Delete.self)
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules {
    public enum Request {}
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerRuleCreate
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(data: Datadog.SensitiveDataScannerRuleCreate, meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerRuleUpdate
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(data: Datadog.SensitiveDataScannerRuleUpdate, meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.data = data
            self.meta = meta
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner.Config.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.meta = meta
        }
    }
}
