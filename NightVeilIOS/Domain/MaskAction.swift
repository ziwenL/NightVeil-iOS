import Foundation

enum MaskAction: Equatable {
    case start
    case stop
    case setOpacity(Int)
    case increase
    case decrease
}
