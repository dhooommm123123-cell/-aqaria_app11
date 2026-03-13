const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

const files = [
  'main.dart',
  'core\\constants\\dummy_data.dart',
  'screens\\home\\home_screen.dart',
  'screens\\property_details\\property_details_screen.dart',
  'screens\\projects\\projects_screen.dart',
];

// Delete specific files
files.forEach(f => {
  const fp = path.join(base, f);
  try { fs.unlinkSync(fp); console.log('DELETED: ' + f); }
  catch(e) { console.log('SKIP: ' + f + ' (' + e.code + ')'); }
});

// Delete all files in auth dir
const authDir = path.join(base, 'screens', 'auth');
try {
  const items = fs.readdirSync(authDir);
  items.forEach(item => {
    const fp = path.join(authDir, item);
    if (fs.statSync(fp).isFile()) {
      fs.unlinkSync(fp);
      console.log('DELETED auth: ' + item);
    }
  });
} catch(e) { console.log('AUTH DIR: ' + e.code); }

console.log('CLEANUP DONE');
