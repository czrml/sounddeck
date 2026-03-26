## Known Issues

#### Player View Slider

- Player View Slider jumps when changing seek position, this happens because we
  need to use a local state for the seeking value, and when sending the seek
  command to the playerback manager the seek time might not update imeditially
  before the slider second by second updates.
- When moving the slider all the way to the side, the slider doesn't register
  onEditingChanged to false, this causes the slider to remain in seeking state
  until another drag and release is made to the slider. This seems to be a bug
  in the SwiftUI Slider component.
- Overall the slider implementation should be refactored into a new custom
  component and not use the SwiftUI Slider component.

### iTunes API Search

- The api doesn't seem to support pagination, some answers investigated suggest
  that the pagination existed but it was either removed or reimplemented in a
  different way.
- Other pagintations methods were tested like offset and cursor but they didn't
  work.
- The current code implements a simple page and limit pagination, although it's
  not supported on the API side, the client side implementation is working. The
  only problem with that is that the returned data has the same id as the
  previous page which can cause problems with SwiftUI.

### Swift6 Support

- Some native types like Codable and Equatable are not fully compatible with
  Swift6 strict concurrency, this is a known issue and there is no workaround
  for it yet. This made some functions and features to be annotated with
  @MainActor to avoid runtime crashes.
