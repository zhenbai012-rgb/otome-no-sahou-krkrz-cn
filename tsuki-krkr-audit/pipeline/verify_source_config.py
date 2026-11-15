"""Original config validation now runs against real KAG and sound buffers.

The previous Window/audio stubs could not check the completed reader bindings.
"""
from verify_reader_settings import main
if __name__=='__main__':main()
