Let's make this a bit more robust
  Path module only validates at the _directory_ level
  If the directory validates successfully,
module Collection appends `val filename` to the path
Checks for paths:
  directory exists
  User has permission to write to the directory

  Responsibility of module Collection
Append filename to path (currently hardcoded as "collection" but should be parameterized.)
  Check that either:
  No file exists at that location
  OR The file exists, and it's owned by our program
  For this check to be done, I should come up with some kind of header format
  This could go inside the main stanza so we still read the whole file with a single call to Collection.read?
  Or a separate stanza, so we call Collection.read_header to validate the file, then Collection.read_contents to read the contents?

So hopefully we're seperating concerns sensibly between modules:
  module Path - directory level operations
  module Collection - file leve l operations
  module Storage - co-ordination between Path and Collection to implement high-level load and save functions.
  So the rest of the program should only ever call into module Storage, and never directly use the Path and Collection APIs.
  I wonder if there's a way to control which modules can access another module's API?

Ok so I've started making this module Config. This evaluates XDG_DATA_HOME and
HOME to generate default values for the data storage path. But I wonder if I
should use native Cmdliner features to implement this functionality?
