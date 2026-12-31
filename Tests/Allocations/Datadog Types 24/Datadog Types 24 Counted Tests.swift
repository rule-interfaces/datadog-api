#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Types_1
    import Datadog_Types_24
    import Testing

    extension Allocations {
        @Test
        func `Attributes of an analysis response`() {
            Self.record("Datadog.AnalysisResponseDataAttributes.init(errors:ruleResponses:)", expected: 0) {
                Benchmark.consume(Datadog.AnalysisResponseDataAttributes(errors: [], ruleResponses: []))
            }
        }
    }
#endif
