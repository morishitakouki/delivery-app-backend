FROM ruby:3.3
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client
WORKDIR /myapp
COPY Gemfile /myapp/Gemfile
COPY Gemfile.lock /myapp/Gemfile.lock
RUN bundle install

#起動時に実行するスクリプト
COPY entrypoint.sh /usr/bin/
#実行権限を与える
RUN chmod +x /usr/bin/entrypoint.sh
#コンテナが起動するたびにこれを実行する
ENTRYPOINT [ "entrypoint.sh" ]
EXPOSE 3000

#コンテナ外からアクセスするために CMDはコンテナ立ち上げ時に実行される
CMD ["rails", "server","-b", "0.0.0.0"]