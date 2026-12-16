FROM ruby:4.0.10-trixie@sha256:d5115d88dd8b35eaea515d02f12c29aba5d2c4db287016914201b2f008a76476

RUN useradd -d /tmp appuser \
  && gem install sinatra rackup puma
WORKDIR /usr/src/app
COPY ./app.rb .
USER appuser
ENV APP_ENV=production
CMD ["ruby", "app.rb"]
