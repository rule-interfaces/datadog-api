public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TeamsOwnership: TeamsOwnership.Interface, Sendable {
        public protocol Interface {
            var mappings: DatadogContracts10.V2.Rum.Config.TeamsOwnership.Mappings { get }
            var rules: DatadogContracts10.V2.Rum.Config.TeamsOwnership.Rules { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Config.TeamsOwnership: HTTP.Interface {}
