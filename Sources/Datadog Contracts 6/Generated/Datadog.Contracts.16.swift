import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts6.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContainerImages: ContainerImages.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts6.V2.ContainerImages.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ContainerImagesResponse
        }
    }
}

extension DatadogContracts6.V2.ContainerImages: HTTP.Interface {}

extension DatadogContracts6.V2.ContainerImages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/container_images"
        HTTP.Query.form(DatadogContracts6.V2.ContainerImages.Request.ListQuery.self)
    }
}

extension DatadogContracts6.V2.ContainerImages {
    public enum Request {}
}

extension DatadogContracts6.V2.ContainerImages.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("filter[tags]")
        public var filterTags: String?
        public var groupBy: String?
        public var sort: String?
        @Named("page[size]")
        public var pageSize: Int32?
        @Named("page[cursor]")
        public var pageCursor: String?

        public init(filterTags: String? = nil, groupBy: String? = nil, sort: String? = nil, pageSize: Int32? = nil, pageCursor: String? = nil) {
            self.filterTags = filterTags
            self.groupBy = groupBy
            self.sort = sort
            self.pageSize = pageSize
            self.pageCursor = pageCursor
        }
    }
}
