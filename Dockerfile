FROM ubuntu:22.04

RUN apt update && apt install -y time make gcc gfortran

# Meus scripts
COPY get_footprint.sh /
RUN chmod +x /get_footprint.sh


# Nas
COPY NPB3.4.3 /NPB3.4.3

WORKDIR /NPB3.4.3/NPB3.4-OMP/

#RUN make "bt" CLASS="C"
#RUN make "cg" CLASS="C"
#RUN make "ep" CLASS="C"
#RUN make "ft" CLASS="C"
#RUN make "is" CLASS="C"
#RUN make "lu" CLASS="C"
#RUN make "mg" CLASS="C"
#RUN make "sp" CLASS="C"
#RUN make "ua" CLASS="C"


RUN make "bt" CLASS="D"
RUN make "cg" CLASS="D"
RUN make "ep" CLASS="D"
RUN make "ft" CLASS="D"
#RUN make "is" CLASS="D" <= Precisaria de outro compilador
RUN make "lu" CLASS="D"
RUN make "mg" CLASS="D"
RUN make "sp" CLASS="D"
RUN make "ua" CLASS="D"

WORKDIR /

RUN apt install -y python3
COPY get_all_footprints*.py /

ENV OMP_NUM_THREADS=4

CMD ["/bin/bash"]
