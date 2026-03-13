// Master script: delete old files and recreate them all
console.log('=== AQARI APP FILE RECREATION ===');
console.log('Step 1: Deleting old files...');
require('./_recreate1.js');
console.log('Step 2: Recreating dummy_data.dart...');
require('./_recreate2.js');
console.log('Step 3: Recreating home_screen.dart...');
require('./_recreate3.js');
console.log('Step 4: Recreating property_details_screen.dart...');
require('./_recreate4.js');
console.log('Step 5: Recreating projects_screen.dart...');
require('./_recreate5.js');
console.log('Step 6: Recreating login_screen.dart...');
require('./_recreate6.js');
console.log('Step 7: Recreating register_screen.dart...');
require('./_recreate7.js');
console.log('=== ALL FILES RECREATED SUCCESSFULLY ===');
