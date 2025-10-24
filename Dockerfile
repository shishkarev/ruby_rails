FROM ruby:3.2.4-alpine3.18

RUN apk add --update --no-cache build-base git vips libpq-dev sqlite-libs tzdata less
RUN apk add --no-cache bash

ENV APP_PATH=/usr/src
WORKDIR $APP_PATH

COPY Gemfile* $APP_PATH/
RUN bundle install -j4

COPY . .

EXPOSE 3000

CMD ["rails", "server", "-b", "0.0.0.0"]
