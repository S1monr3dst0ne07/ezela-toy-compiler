import sys

src = sys.argv[1]
blob   = open(src       , 'rb').read()
output = open(sys.argv[2], 'w')

for byte in blob:
	output.write(f"emit8({byte}); ")
	



