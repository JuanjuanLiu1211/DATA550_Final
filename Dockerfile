FROM rocker/verse:4.4.1

WORKDIR /project

COPY .Rprofile renv.lock Makefile ./
COPY renv/activate.R renv/settings.json ./renv/
RUN make install

COPY data/ ./data/
COPY R/ ./R/
COPY Final.Rmd ./
RUN mkdir -p output /report

CMD ["sh", "-c", "make Final.html && cp Final.html /report/Final.html"]
