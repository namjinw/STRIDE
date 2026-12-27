const baseUrl = 'http://10.0.2.2:4000';
const header = {'Content-Type': 'application/json'};

header2(String token) => {
  'Content-Type': 'application/json',
  'Authorization': 'Bearer $token',
};
