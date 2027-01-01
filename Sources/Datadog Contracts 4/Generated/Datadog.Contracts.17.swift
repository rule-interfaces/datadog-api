public import Datadog_Types
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts4.V2.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.FleetSchedulesV2Response
            func get(id: String) async throws(Datadog.Failure) -> Datadog.FleetScheduleV2Response
        }
    }
}

extension DatadogContracts4.V2.Fleet.Schedules: HTTP.Interface {}

extension DatadogContracts4.V2.Fleet.Schedules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/schedules"
    }
}

extension DatadogContracts4.V2.Fleet.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/fleet/schedules"
        \.id
    }
}
