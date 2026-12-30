public import Coder
public import Datadog_Calls_1
public import IETF_RFC_9562

extension Datadog.Path.V2.Page.Maintenance {
    public struct Updates: Sendable {
        package let contract: DatadogContracts.API
        package let pageId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let maintenanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Page.Maintenance {
    public var updates: Datadog.Path.V2.Page.Maintenance.Updates { .init(contract: contract, pageId: pageId, maintenanceId: maintenanceId) }
}
