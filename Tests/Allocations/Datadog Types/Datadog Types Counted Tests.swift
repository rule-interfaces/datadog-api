#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Types
    import Testing

    extension Allocations {
        @Test
        func `Analysis responses`() {
            let attributes = Datadog.AnalysisResponseDataAttributes(errors: [], ruleResponses: [])
            let data = Datadog.AnalysisResponseData(attributes: attributes, id: "invented")
            Self.record("Datadog.AnalysisResponseData.init(attributes:id:)", expected: 0) {
                Benchmark.consume(Datadog.AnalysisResponseData(attributes: attributes, id: "invented"))
            }
            Self.record("Datadog.AnalysisResponse.init(data:)", expected: 0) { Benchmark.consume(Datadog.AnalysisResponse(data: data)) }
        }
    }
#endif
