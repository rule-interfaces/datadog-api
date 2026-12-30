public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Csm.Onboarding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CoverageAnalysis: CoverageAnalysis.Interface, Sendable {
        public protocol Interface {
            var cloudAccounts: DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts { get }
            var hostsAndContainers: DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers { get }
            var serverless: DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis.Serverless { get }
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis: HTTP.Interface {}
