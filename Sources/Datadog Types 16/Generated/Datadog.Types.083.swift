public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXMetadata: Hashable, Sendable, JSON.Coded {
        public var component: Datadog.CycloneDXMetadataComponent
        public var tools: Datadog.CycloneDXMetadataTools

        public init(component: Datadog.CycloneDXMetadataComponent, tools: Datadog.CycloneDXMetadataTools) {
            self.component = component
            self.tools = tools
        }
    }
}
