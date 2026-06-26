#!/bin/bash
# Seed data expansion script
# Adds 25 new technicians to the ResponderFix database
set -e

echo "=== Adding 25 Expanded Technicians ==="

# ============================================================
# SIDDONS-MARTIN EMERGENCY GROUP (TX, NM, AR, LA, TN, NV, UT)
# ============================================================

# 1. Siddons-Martin Emergency Group - Houston, TX
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000001', 'Siddons-Martin Emergency Group', 'Houston', 'TX', 1, 'Siddons-Martin Emergency Group', 'Full-service fire apparatus repair, custom chassis, aerials, pumpers. Pierce Manufacturing Master Dealer/Service Center.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000001', 'a0000002-0000-0000-0000-000000000001', 'Fire Apparatus Repair', 30)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000002', 'a0000002-0000-0000-0000-000000000001', 'Custom Chassis', 25)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000003', 'a0000002-0000-0000-0000-000000000001', 'Aerial Service', 25)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000001', 'a0000002-0000-0000-0000-000000000001', 'Pierce Master Dealer/Service Center', 'Pierce Manufacturing', 1)"

# 2. Siddons-Martin Emergency Group - Cedar Hill, TX
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000002', 'Siddons-Martin Emergency Group', 'Cedar Hill', 'TX', 0, 'Siddons-Martin Emergency Group', 'Fire apparatus maintenance, chassis repair, pump testing. Pierce authorized service center.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000004', 'a0000002-0000-0000-0000-000000000002', 'Fire Apparatus Maintenance', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000005', 'a0000002-0000-0000-0000-000000000002', 'Chassis Repair', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000006', 'a0000002-0000-0000-0000-000000000002', 'Pump Testing', 18)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000002', 'a0000002-0000-0000-0000-000000000002', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"

# 3. Siddons-Martin Emergency Group - Corpus Christi, TX
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000003', 'Siddons-Martin Emergency Group', 'Corpus Christi', 'TX', 0, 'Siddons-Martin Emergency Group', 'Apparatus repair, inspections, and preventive maintenance.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000007', 'a0000002-0000-0000-0000-000000000003', 'Preventive Maintenance', 15)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000008', 'a0000002-0000-0000-0000-000000000003', 'Apparatus Inspections', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000003', 'a0000002-0000-0000-0000-000000000003', 'Factory-Trained Technician', 'Pierce Manufacturing', 1)"

# 4. Emergency Vehicle Collision Center - Brookshire, TX
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000004', 'Emergency Vehicle Collision Center', 'Brookshire', 'TX', 0, 'Emergency Vehicle Collision Center', 'Specialized collision repair for emergency vehicles, body work, and paint. Siddons-Martin affiliate.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000009', 'a0000002-0000-0000-0000-000000000004', 'Collision Repair', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000010', 'a0000002-0000-0000-0000-000000000004', 'Body Work & Paint', 20)"

# 5. Siddons-Martin Emergency Group - Albuquerque, NM
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000005', 'Siddons-Martin Emergency Group', 'Albuquerque', 'NM', 0, 'Siddons-Martin Emergency Group', 'Full fire apparatus service for the Southwest region. Pierce authorized service.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000011', 'a0000002-0000-0000-0000-000000000005', 'Fire Apparatus Service', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000004', 'a0000002-0000-0000-0000-000000000005', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"

# 6. Siddons-Martin Emergency Group - Conway, AR
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000006', 'Siddons-Martin Emergency Group', 'Conway', 'AR', 0, 'Siddons-Martin Emergency Group', 'Fire truck maintenance, pump repair, and aerial service. Pierce and Frontline Communications authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000012', 'a0000002-0000-0000-0000-000000000006', 'Pump Repair', 15)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000013', 'a0000002-0000-0000-0000-000000000006', 'Aerial Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000005', 'a0000002-0000-0000-0000-000000000006', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000006', 'a0000002-0000-0000-0000-000000000006', 'Frontline Communications Authorized', 'Frontline Communications', 1)"

# 7. Siddons-Martin Emergency Group - Harvey, LA
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000007', 'Siddons-Martin Emergency Group', 'Harvey', 'LA', 0, 'Siddons-Martin Emergency Group', 'Apparatus repair, electrical systems, and fire pump service. Regional authorized service center.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000014', 'a0000002-0000-0000-0000-000000000007', 'Electrical Systems', 18)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000015', 'a0000002-0000-0000-0000-000000000007', 'Fire Pump Service', 18)"

# 8. Siddons-Martin Emergency Group - Nashville, TN
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000008', 'Siddons-Martin Emergency Group', 'Nashville', 'TN', 0, 'Siddons-Martin Emergency Group', 'Fleet maintenance, apparatus repair, and parts sales. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000016', 'a0000002-0000-0000-0000-000000000008', 'Fleet Maintenance', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000017', 'a0000002-0000-0000-0000-000000000008', 'Parts Sales', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000007', 'a0000002-0000-0000-0000-000000000008', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# 9. Siddons-Martin Emergency Group - Sparks, NV
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000009', 'Siddons-Martin Emergency Group', 'Sparks', 'NV', 0, 'Siddons-Martin Emergency Group', 'Fire apparatus service and maintenance for Nevada agencies. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000018', 'a0000002-0000-0000-0000-000000000009', 'Fire Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000008', 'a0000002-0000-0000-0000-000000000009', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# 10. Siddons-Martin Emergency Group - Salt Lake City, UT
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000010', 'Siddons-Martin Emergency Group', 'West Valley City', 'UT', 0, 'Siddons-Martin Emergency Group', 'Regional service hub for Utah fire departments. Pierce authorized service center.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000019', 'a0000002-0000-0000-0000-000000000010', 'Fire Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000009', 'a0000002-0000-0000-0000-000000000010', 'Pierce Authorized Service Center', 'Pierce Manufacturing', 1)"

# ============================================================
# ATLANTIC EMERGENCY SOLUTIONS (OH, NC, VA, MD, KY, WV)
# ============================================================

# 11. Atlantic Emergency Solutions - Columbus, OH
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000011', 'Atlantic Emergency Solutions', 'Reynoldsburg', 'OH', 0, 'Atlantic Emergency Solutions', 'Fire apparatus repair, maintenance, and equipment mounting. Pierce Manufacturing authorized service.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000020', 'a0000002-0000-0000-0000-000000000011', 'Fire Apparatus Repair', 25)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000021', 'a0000002-0000-0000-0000-000000000011', 'Equipment Mounting', 25)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000010', 'a0000002-0000-0000-0000-000000000011', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"

# 12. Atlantic Emergency Solutions - Findlay, OH
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000012', 'Atlantic Emergency Solutions', 'Findlay', 'OH', 0, 'Atlantic Emergency Solutions', 'Apparatus service, pump testing, and chassis repair. Factory-authorized technicians.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000022', 'a0000002-0000-0000-0000-000000000012', 'Pump Testing', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000023', 'a0000002-0000-0000-0000-000000000012', 'Chassis Repair', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000011', 'a0000002-0000-0000-0000-000000000012', 'Factory-Authorized Technician', 'Multiple Brands', 1)"

# 13. Atlantic Emergency Solutions - Macedonia, OH
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000013', 'Atlantic Emergency Solutions', 'Macedonia', 'OH', 0, 'Atlantic Emergency Solutions', 'Full-service apparatus repair and specialized maintenance. Pierce and Frontline Communications authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000024', 'a0000002-0000-0000-0000-000000000013', 'Full-Service Repair', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000012', 'a0000002-0000-0000-0000-000000000013', 'Pierce Authorized', 'Pierce Manufacturing', 1)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000013', 'a0000002-0000-0000-0000-000000000013', 'Frontline Communications Authorized', 'Frontline Communications', 1)"

# 14. Macedonia Paint and Collision Center - Macedonia, OH
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000014', 'Macedonia Paint and Collision Center', 'Macedonia', 'OH', 0, 'Macedonia Paint and Collision Center', 'Emergency vehicle body repair, paint, and collision services. Atlantic Emergency Solutions affiliate.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000025', 'a0000002-0000-0000-0000-000000000014', 'Collision Repair', 18)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000026', 'a0000002-0000-0000-0000-000000000014', 'Body Work & Paint', 18)"

# 15. Atlantic Emergency Solutions - Charlotte, NC
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000015', 'Atlantic Emergency Solutions', 'Charlotte', 'NC', 0, 'Atlantic Emergency Solutions', 'Fire truck maintenance, aerial inspections, and pump repair. Pierce authorized service provider.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000027', 'a0000002-0000-0000-0000-000000000015', 'Aerial Inspections', 20)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000028', 'a0000002-0000-0000-0000-000000000015', 'Pump Repair', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000014', 'a0000002-0000-0000-0000-000000000015', 'Pierce Authorized Service Provider', 'Pierce Manufacturing', 1)"

# 16. Atlantic Emergency Solutions - Fayetteville, NC
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000016', 'Atlantic Emergency Solutions', 'Fayetteville', 'NC', 0, 'Atlantic Emergency Solutions', 'Chassis maintenance, apparatus repair, and parts support. Factory-trained staff.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000029', 'a0000002-0000-0000-0000-000000000016', 'Chassis Maintenance', 18)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000030', 'a0000002-0000-0000-0000-000000000016', 'Parts Support', 15)"

# 17. Atlantic Emergency Solutions - Manassas, VA
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000017', 'Atlantic Emergency Solutions', 'Manassas', 'VA', 0, 'Atlantic Emergency Solutions', 'Headquarters for major Mid-Atlantic apparatus service, full repairs. Pierce, Frontline, and multiple equipment brands.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000031', 'a0000002-0000-0000-0000-000000000017', 'Full-Service Repair', 30)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000015', 'a0000002-0000-0000-0000-000000000017', 'Pierce Authorized', 'Pierce Manufacturing', 1)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000016', 'a0000002-0000-0000-0000-000000000017', 'Frontline Communications Authorized', 'Frontline Communications', 1)"

# 18. Atlantic Emergency Solutions - Yorktown, VA
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000018', 'Atlantic Emergency Solutions', 'Yorktown', 'VA', 0, 'Atlantic Emergency Solutions', 'Hampton Roads regional service hub, apparatus maintenance. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000032', 'a0000002-0000-0000-0000-000000000018', 'Apparatus Maintenance', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000017', 'a0000002-0000-0000-0000-000000000018', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# 19. Atlantic Emergency Solutions - Hanover, MD
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000019', 'Atlantic Emergency Solutions', 'Hanover', 'MD', 0, 'Atlantic Emergency Solutions', 'Baltimore area apparatus service and equipment installation. Factory-authorized technicians.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000033', 'a0000002-0000-0000-0000-000000000019', 'Equipment Installation', 18)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000018', 'a0000002-0000-0000-0000-000000000019', 'Factory-Authorized Technician', 'Multiple Brands', 1)"

# 20. Atlantic Emergency Solutions - Shelbyville, KY
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000020', 'Atlantic Emergency Solutions', 'Shelbyville', 'KY', 0, 'Atlantic Emergency Solutions', 'Apparatus repair and maintenance for Kentucky agencies. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000034', 'a0000002-0000-0000-0000-000000000020', 'Apparatus Repair', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000019', 'a0000002-0000-0000-0000-000000000020', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# 21. Atlantic Emergency Solutions - Milton, WV
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000021', 'Atlantic Emergency Solutions', 'Milton', 'WV', 0, 'Atlantic Emergency Solutions', 'West Virginia regional hub for fire apparatus service. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000035', 'a0000002-0000-0000-0000-000000000021', 'Fire Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000020', 'a0000002-0000-0000-0000-000000000021', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# ============================================================
# RELIANT FIRE APPARATUS (MI, IA)
# ============================================================

# 22. Reliant Fire Apparatus - Wixom, MI
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000022', 'Reliant Fire Apparatus', 'Wixom', 'MI', 0, 'Reliant Fire Apparatus', 'Full-service fire apparatus repair and maintenance. Pierce authorized service provider.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000036', 'a0000002-0000-0000-0000-000000000022', 'Fire Apparatus Repair', 20)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000021', 'a0000002-0000-0000-0000-000000000022', 'Pierce Authorized Service Provider', 'Pierce Manufacturing', 1)"

# 23. Reliant Fire Apparatus - Des Moines, IA
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000023', 'Reliant Fire Apparatus', 'Des Moines', 'IA', 0, 'Reliant Fire Apparatus', 'Iowa regional hub for apparatus service and parts. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000037', 'a0000002-0000-0000-0000-000000000023', 'Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000038', 'a0000002-0000-0000-0000-000000000023', 'Parts', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000022', 'a0000002-0000-0000-0000-000000000023', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# ============================================================
# ATLANTIC EMERGENCY SOLUTIONS - MORE NC, VA
# ============================================================

# 24. Atlantic Emergency Solutions - Colfax, NC
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000024', 'Atlantic Emergency Solutions', 'Colfax', 'NC', 0, 'Atlantic Emergency Solutions', 'Greensboro/Triad area apparatus service and repair. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000039', 'a0000002-0000-0000-0000-000000000024', 'Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000023', 'a0000002-0000-0000-0000-000000000024', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

# 25. Atlantic Emergency Solutions - Vinton, VA
team-db "INSERT OR IGNORE INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000002-0000-0000-0000-000000000025', 'Atlantic Emergency Solutions', 'Vinton', 'VA', 0, 'Atlantic Emergency Solutions', 'Roanoke area regional service hub. Pierce authorized.', 1)"
team-db "INSERT OR IGNORE INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('e0000001-0000-0000-0000-000000000040', 'a0000002-0000-0000-0000-000000000025', 'Apparatus Service', 15)"
team-db "INSERT OR IGNORE INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('f0000001-0000-0000-0000-000000000024', 'a0000002-0000-0000-0000-000000000025', 'Pierce Authorized', 'Pierce Manufacturing', 1)"

echo ""
echo "=== Expansion Complete ==="
echo "New techs:"
team-db "SELECT name, location_city, location_state FROM technicians WHERE id LIKE 'a0000002%' ORDER BY location_state"
echo ""
echo "Total technicians in DB:"
team-db "SELECT COUNT(*) as count FROM technicians"