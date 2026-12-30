public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts15.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelLabApi: ModelLabApi.Interface, Sendable {
        public protocol Interface {
            var artifacts: DatadogContracts15.V2.ModelLabApi.Artifacts { get }
            var facetKeys: DatadogContracts15.V2.ModelLabApi.FacetKeys { get }
            var facetValues: DatadogContracts15.V2.ModelLabApi.FacetValues { get }
            var projectFacetKeys: DatadogContracts15.V2.ModelLabApi.ProjectFacetKeys { get }
            var projectFacetValues: DatadogContracts15.V2.ModelLabApi.ProjectFacetValues { get }
            var projects: DatadogContracts15.V2.ModelLabApi.Projects { get }
            var runs: DatadogContracts15.V2.ModelLabApi.Runs { get }
        }
    }
}

extension DatadogContracts15.V2.ModelLabApi: HTTP.Interface {}
