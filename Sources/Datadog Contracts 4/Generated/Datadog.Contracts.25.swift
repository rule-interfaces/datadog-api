public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts4.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppBuilder: AppBuilder.Interface, Sendable {
        public protocol Interface {
            var apps: DatadogContracts4.V2.AppBuilder.Apps { get }
            var blueprint: DatadogContracts4.V2.AppBuilder.Blueprint { get }
            var blueprints: DatadogContracts4.V2.AppBuilder.Blueprints { get }
            var tags: DatadogContracts4.V2.AppBuilder.Tags { get }
        }
    }
}

extension DatadogContracts4.V2.AppBuilder: HTTP.Interface {}
