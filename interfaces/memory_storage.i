%{
#include <memory_storage.hpp>
%}

%apply char *INOUT {char *read_buf};

// Not a Go API. The shared_ptr<torrent> argument makes SWIG emit the
// torrent shared_ptr wrapper twice (native_handle already has one).
%ignore libtorrent::memory_storage::drop_piece_on_network_thread;

%include <memory_storage.hpp>
