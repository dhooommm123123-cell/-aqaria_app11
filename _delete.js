const fs = require('fs');
const files = [
  'C:\\Users\\prns-\\Desktop\\aqari_app\\lib\\main.dart',
  'C:\\Users\\prns-\\Desktop\\aqari_app\\lib\\core\\constants\\dummy_data.dart',
  'C:\\Users\\prns-\\Desktop\\aqari_app\\lib\\screens\\home\\home_screen.dart',
  'C:\\Users\\prns-\\Desktop\\aqari_app\\lib\\screens\\property_details\\property_details_screen.dart',
  'C:\\Users\\prns-\\Desktop\\aqari_app\\lib\\screens\\projects\\projects_screen.dart',
];
files.forEach(f => {
  try { fs.unlinkSync(f); console.log('Deleted:', f); }
  catch(e) { console.log('Skip:', f, e.message); }
});
console.log('DONE');
