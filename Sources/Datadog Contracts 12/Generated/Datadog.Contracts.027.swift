public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResolveVulnerableSymbols: ResolveVulnerableSymbols.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.ResolveVulnerableSymbolsResponse
        }
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols: HTTP.Interface {}

extension DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/static-analysis-sca/vulnerabilities/resolve-vulnerable-symbols"
        HTTP.Body.json(DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ResolveVulnerableSymbolsRequestData?

        public init(data: Datadog.ResolveVulnerableSymbolsRequestData? = nil) {
            self.data = data
        }
    }
}
