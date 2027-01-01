public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            var browser: DatadogContracts12.V2.Synthetics.Tests.Browser { get }
            var bulkDelete: DatadogContracts12.V2.Synthetics.Tests.BulkDelete { get }
            var fast: DatadogContracts12.V2.Synthetics.Tests.Fast { get }
            var network: DatadogContracts12.V2.Synthetics.Tests.Network { get }
            var pollResults: DatadogContracts12.V2.Synthetics.Tests.PollResults { get }
            var files: DatadogContracts12.V2.Synthetics.Tests.Files { get }
            var parentSuites: DatadogContracts12.V2.Synthetics.Tests.ParentSuites { get }
            var results: DatadogContracts12.V2.Synthetics.Tests.Results { get }
            var versionHistory: DatadogContracts12.V2.Synthetics.Tests.VersionHistory { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests: HTTP.Interface {}
