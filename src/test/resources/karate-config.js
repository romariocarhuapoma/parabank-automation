function fn() {
  var env = karate.env;
  karate.log('karate.env system property was:', env);
  
  if (!env) {
    env = 'test';
  }
  
  var config = {
    baseUrl: 'https://parabank.parasoft.com/parabank/services/bank',
    webUrl: 'https://parabank.parasoft.com/parabank',
    defaultTimeout: 30000
  };
  
  if (env == 'dev') {
    config.baseUrl = 'http://localhost:8080/parabank/services/bank';
  } else if (env == 'test') {
    config.baseUrl = 'https://parabank.parasoft.com/parabank/services/bank';
  }
  
  karate.configure('connectTimeout', config.defaultTimeout);
  karate.configure('readTimeout', config.defaultTimeout);
  
  return config;
}
