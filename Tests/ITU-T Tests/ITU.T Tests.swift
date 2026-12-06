import ITU_T
import Testing

extension ITU.T {
    @Suite
    struct Namespace {
        @Test
        func exists() {
            #expect(ITU.T.self == ITU.T.self)
        }
    }
}
