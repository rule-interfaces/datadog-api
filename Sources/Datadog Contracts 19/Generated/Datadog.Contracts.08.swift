public import Datadog_Types
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts19.V2.SensitiveDataScanner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var groups: DatadogContracts19.V2.SensitiveDataScanner.Config.Groups { get }
            var rules: DatadogContracts19.V2.SensitiveDataScanner.Config.Rules { get }
            var standardPatterns: DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns { get }
            func list() async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerGetConfigResponse
            func update(_ request: DatadogContracts19.V2.SensitiveDataScanner.Config.Request.Update) async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerReorderGroupsResponse
        }
    }
}

extension DatadogContracts19.V2.SensitiveDataScanner.Config: HTTP.Interface {}

extension DatadogContracts19.V2.SensitiveDataScanner.Config.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sensitive-data-scanner/config"
    }
}

extension DatadogContracts19.V2.SensitiveDataScanner.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/sensitive-data-scanner/config"
        HTTP.Body.json(DatadogContracts19.V2.SensitiveDataScanner.Config.Request.Update.self)
    }
}

extension DatadogContracts19.V2.SensitiveDataScanner.Config {
    public enum Request {}
}

extension DatadogContracts19.V2.SensitiveDataScanner.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SensitiveDataScannerReorderConfig
        public var meta: Datadog.SensitiveDataScannerMetaVersionOnly

        public init(data: Datadog.SensitiveDataScannerReorderConfig, meta: Datadog.SensitiveDataScannerMetaVersionOnly) {
            self.data = data
            self.meta = meta
        }
    }
}
