# IntyBASIC Development Environment
# Docker container with complete Intellivision development toolchain
#
# Build: docker build -t intybasic-dev .
# Run:   docker run -it --rm -v $(pwd):/workspace intybasic-dev

FROM ubuntu:24.04

LABEL maintainer="IntyBASIC Development"
LABEL description="Complete Intellivision development environment with IntyBASIC, as1600, and jzintv"

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    wget \
    unzip \
    bison \
    flex \
    libsdl1.2-dev \
    libreadline-dev \
    nano \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /opt

# Build IntyBASIC
RUN git clone https://github.com/nanochess/IntyBASIC.git && \
    cd IntyBASIC && \
    make && \
    cp intybasic /usr/local/bin/ && \
    cp intybasic_prologue.asm /usr/local/share/ && \
    cp intybasic_epilogue.asm /usr/local/share/ && \
    cp manual.txt /usr/local/share/intybasic_manual.txt

# Build jzintv and SDK-1600 tools
RUN git clone https://github.com/lutris/jzintv.git && \
    cd jzintv && \
    make -f Makefile.linux && \
    cp bin/as1600 /usr/local/bin/ 2>/dev/null || true && \
    cp bin/jzintv /usr/local/bin/ 2>/dev/null || true && \
    cp bin/bin2rom /usr/local/bin/ 2>/dev/null || true && \
    cp bin/rom2bin /usr/local/bin/ 2>/dev/null || true

# Create ROM directory
RUN mkdir -p /root/.jzintv

# Create helper scripts
RUN echo '#!/bin/bash\n\
if [[ $# -lt 1 ]]; then\n\
    echo "Usage: intybuild source.bas [output_name]"\n\
    exit 1\n\
fi\n\
SOURCE="$1"\n\
BASENAME="${2:-$(basename "$SOURCE" .bas)}"\n\
echo "Compiling $SOURCE to ${BASENAME}.asm..."\n\
intybasic "$SOURCE" "${BASENAME}.asm" /usr/local/share/ || exit 1\n\
echo "Assembling ${BASENAME}.asm to ${BASENAME}.bin..."\n\
as1600 -o "${BASENAME}.bin" -l "${BASENAME}.lst" "${BASENAME}.asm" || exit 1\n\
echo "Build complete: ${BASENAME}.bin"\n\
echo "To run: jzintv ${BASENAME}.bin"\n\
' > /usr/local/bin/intybuild && chmod +x /usr/local/bin/intybuild

RUN echo '#!/bin/bash\n\
if [[ $# -lt 1 ]]; then\n\
    echo "Usage: intyrun source.bas"\n\
    exit 1\n\
fi\n\
SOURCE="$1"\n\
BASENAME="$(basename "$SOURCE" .bas)"\n\
intybuild "$SOURCE" "$BASENAME" || exit 1\n\
if [[ -f "/root/.jzintv/exec.bin" ]] && [[ -f "/root/.jzintv/grom.bin" ]]; then\n\
    jzintv -e /root/.jzintv/exec.bin -g /root/.jzintv/grom.bin "${BASENAME}.bin"\n\
else\n\
    echo "Warning: ROM files not found. Running without ROM..."\n\
    jzintv "${BASENAME}.bin" || echo "Cannot run without ROM files"\n\
fi\n\
' > /usr/local/bin/intyrun && chmod +x /usr/local/bin/intyrun

# Set up workspace directory
WORKDIR /workspace

# Create welcome message
RUN echo '#!/bin/bash\n\
echo "========================================"\n\
echo "IntyBASIC Development Environment"\n\
echo "========================================"\n\
echo ""\n\
echo "Tools available:"\n\
echo "  intybasic - IntyBASIC compiler"\n\
echo "  as1600    - Assembler"\n\
echo "  jzintv    - Emulator (requires ROM files)"\n\
echo ""\n\
echo "Helper commands:"\n\
echo "  intybuild source.bas  - Compile and assemble"\n\
echo "  intyrun source.bas    - Build and run"\n\
echo ""\n\
echo "Place ROM files (exec.bin, grom.bin) in:"\n\
echo "  /root/.jzintv/"\n\
echo ""\n\
echo "Current directory: $(pwd)"\n\
echo "========================================"\n\
echo ""\n\
' > /usr/local/bin/welcome && chmod +x /usr/local/bin/welcome

# Show welcome message on container start
RUN echo 'welcome' >> /root/.bashrc

# Default command
CMD ["/bin/bash"]
