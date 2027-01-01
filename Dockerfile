FROM ruby:4.0.10

LABEL maintainer="felipe@yerba.dev"

RUN apt-get update && apt-get install -y nodejs --no-install-recommends
RUN gem install bundler:4.0.20

WORKDIR /usr/src/app

COPY Gemfile Gemfile.lock ./

RUN bundle install --jobs 4

COPY . .

RUN RACK_ENV=production SECRET_KEY_BASE=1 bundle exec rake assets:precompile

CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
