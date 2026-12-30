public import Coder
import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts17.V2.Replay.Heatmap {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SnapshotArray
            func create(_ request: DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Create) async throws(Datadog.Failure) -> Datadog.Snapshot
            func update(snapshotId: String, _ request: DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Update) async throws(Datadog.Failure) -> Datadog.Snapshot
            func delete(snapshotId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots: HTTP.Interface {}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/replay/heatmap/snapshots"
        HTTP.Query.form(DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.ListQuery.self)
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/replay/heatmap/snapshots"
        HTTP.Body.json(DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Create.self)
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/replay/heatmap/snapshots"
        \.snapshotId
        HTTP.Body.json(DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request.Update.self)
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/replay/heatmap/snapshots"
        \.snapshotId
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots {
    public enum Request {}
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[view_name]")
        public var filterViewName: String
        @Named("filter[device_type]")
        public var filterDeviceType: String?
        @Named("page[limit]")
        public var pageLimit: Int64?
        @Named("filter[application_id]")
        public var filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(filterViewName: String, filterDeviceType: String? = nil, pageLimit: Int64? = nil, filterApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.filterViewName = filterViewName
            self.filterDeviceType = filterDeviceType
            self.pageLimit = pageLimit
            self.filterApplicationId = filterApplicationId
        }
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SnapshotCreateRequestData

        public init(data: Datadog.SnapshotCreateRequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts17.V2.Replay.Heatmap.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SnapshotUpdateRequestData

        public init(data: Datadog.SnapshotUpdateRequestData) {
            self.data = data
        }
    }
}
