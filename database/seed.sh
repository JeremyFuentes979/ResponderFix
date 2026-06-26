#!/bin/bash
# Seed data population script for ResponderFix
# Populates technicians, certifications, and specialties tables

set -e

echo "=== Inserting Technicians ==="

# 1. South Coast Fire Equipment - Corona, CA
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000001', 'South Coast Fire Equipment', 'Corona', 'CA', 0, 'South Coast Fire Equipment', 'Full-service fire apparatus repair. Pierce Manufacturing dealer/service.', 1)"

# 2. Spartan Fire & Emergency Apparatus, Inc. - Wellford, SC
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000002', 'Spartan Fire & Emergency Apparatus, Inc.', 'Wellford', 'SC', 0, 'Spartan Fire & Emergency Apparatus', 'Fire apparatus sales and service, refurbishing, parts. Authorized Spartan and Pierce service.', 1)"

# 3. Ten-8 Fire & Safety - Bradenton, FL
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000003', 'Ten-8 Fire & Safety', 'Bradenton', 'FL', 1, 'Ten-8 Fire & Safety', 'Fire and EMS apparatus service, preventive maintenance, pump testing. Multiple service centers across FL and GA.', 1)"

# 4. Fire Line Equipment - New Holland, PA
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000004', 'Fire Line Equipment', 'New Holland', 'PA', 1, 'Fire Line Equipment', 'Fire pump testing (mobile and in-house), collision repair, custom welding, ambulance repair, LiquidSpring suspension.', 1)"

# 5. Hughes Fire Equipment - Springfield, OR
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000005', 'Hughes Fire Equipment', 'Springfield', 'OR', 0, 'Hughes Fire Equipment', 'Maintenance, major repairs, testing & inspections, ambulance remounts. Multiple locations in OR, WA, ID, MT, HI.', 1)"

# 6. Priority Fire Apparatus & Service - Cortland, NY
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000006', 'Priority Fire Apparatus & Service', 'Cortland', 'NY', 0, 'Priority Fire Apparatus & Service', 'General fire apparatus repair, legacy Saulsbury/E-One support.', 1)"

# 7. Premier Fire Apparatus Inc - Lake Katrine, NY
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000007', 'Premier Fire Apparatus Inc', 'Lake Katrine', 'NY', 0, 'Premier Fire Apparatus Inc', 'Fire apparatus repair, maintenance, equipment installation. Authorized service provider for several apparatus brands.', 1)"

# 8. Global Pierce Fire Apparatus - Aurora, IL
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000008', 'Global Pierce Fire Apparatus', 'Aurora', 'IL', 0, 'Global Pierce Fire Apparatus', 'Heavy truck and fire apparatus repair, major system overhauls. Authorized Pierce service.', 1)"

# 9. Legacy Fire Apparatus - Shorewood, IL
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000009', 'Legacy Fire Apparatus', 'Shorewood', 'IL', 0, 'Legacy Fire Apparatus', 'Extensive professional services for major and minor truck issues. NAPA Truck Service Center. EVT certified technicians.', 1)"

# 10. Bulldog Fire Apparatus - Woodville, MA
team-db "INSERT INTO technicians (id, name, location_city, location_state, is_mobile, shop_name, bio, verified) VALUES ('a0000001-0000-0000-0000-000000000010', 'Bulldog Fire Apparatus', 'Woodville', 'MA', 0, 'Bulldog Fire Apparatus', 'Fire apparatus and ambulance service, parts, sales. Multiple locations in MA, CT, NY, PA, LA.', 1)"

echo ""
echo "=== Inserting Specialties ==="

# South Coast Fire Equipment specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000001', 'Fire Apparatus Repair', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000002', 'a0000001-0000-0000-0000-000000000001', 'Pierce Manufacturing Service', 20)"

# Spartan specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000003', 'a0000001-0000-0000-0000-000000000002', 'Fire Apparatus Sales', 30)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000004', 'a0000001-0000-0000-0000-000000000002', 'Fire Apparatus Service', 30)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000005', 'a0000001-0000-0000-0000-000000000002', 'Refurbishing', 25)"

# Ten-8 specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000006', 'a0000001-0000-0000-0000-000000000003', 'Fire Apparatus Service', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000007', 'a0000001-0000-0000-0000-000000000003', 'EMS Apparatus Service', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000008', 'a0000001-0000-0000-0000-000000000003', 'Preventive Maintenance', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000009', 'a0000001-0000-0000-0000-000000000003', 'Pump Testing', 15)"

# Fire Line specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000010', 'a0000001-0000-0000-0000-000000000004', 'Fire Pump Testing', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000011', 'a0000001-0000-0000-0000-000000000004', 'Collision Repair', 18)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000012', 'a0000001-0000-0000-0000-000000000004', 'Custom Welding', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000013', 'a0000001-0000-0000-0000-000000000004', 'Ambulance Repair', 15)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000014', 'a0000001-0000-0000-0000-000000000004', 'LiquidSpring Suspension', 10)"

# Hughes specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000015', 'a0000001-0000-0000-0000-000000000005', 'Maintenance', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000016', 'a0000001-0000-0000-0000-000000000005', 'Major Repairs', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000017', 'a0000001-0000-0000-0000-000000000005', 'Testing & Inspections', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000018', 'a0000001-0000-0000-0000-000000000005', 'Ambulance Remounts', 15)"

# Priority specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000019', 'a0000001-0000-0000-0000-000000000006', 'Fire Apparatus Repair', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000020', 'a0000001-0000-0000-0000-000000000006', 'Legacy Saulsbury Support', 15)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000021', 'a0000001-0000-0000-0000-000000000006', 'Legacy E-One Support', 15)"

# Premier specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000022', 'a0000001-0000-0000-0000-000000000007', 'Fire Apparatus Repair', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000023', 'a0000001-0000-0000-0000-000000000007', 'Maintenance', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000024', 'a0000001-0000-0000-0000-000000000007', 'Equipment Installation', 18)"

# Global Pierce specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000025', 'a0000001-0000-0000-0000-000000000008', 'Heavy Truck Repair', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000026', 'a0000001-0000-0000-0000-000000000008', 'Fire Apparatus Repair', 25)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000027', 'a0000001-0000-0000-0000-000000000008', 'System Overhauls', 20)"

# Legacy specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000028', 'a0000001-0000-0000-0000-000000000009', 'Truck Repair', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000029', 'a0000001-0000-0000-0000-000000000009', 'NAPA Truck Service', 15)"

# Bulldog specialties
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000030', 'a0000001-0000-0000-0000-000000000010', 'Fire Apparatus Service', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000031', 'a0000001-0000-0000-0000-000000000010', 'Ambulance Service', 20)"
team-db "INSERT INTO specialties (id, technician_id, specialty_name, years_experience) VALUES ('b0000001-0000-0000-0000-000000000032', 'a0000001-0000-0000-0000-000000000010', 'Parts & Sales', 20)"

echo ""
echo "=== Inserting Certifications ==="

# South Coast - Pierce authorized
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000001', 'Factory-Trained Technician', 'Pierce Manufacturing', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000002', 'a0000001-0000-0000-0000-000000000001', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"

# Spartan - Authorized service
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000003', 'a0000001-0000-0000-0000-000000000002', 'Authorized Spartan Service', 'Spartan Emergency Response', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000004', 'a0000001-0000-0000-0000-000000000002', 'Authorized Pierce Service', 'Pierce Manufacturing', 1)"

# Ten-8 - Certified EVT
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000005', 'a0000001-0000-0000-0000-000000000003', 'Certified EVT', 'EVTCC', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000006', 'a0000001-0000-0000-0000-000000000003', 'Factory-Authorized Service', 'Multiple Brands', 1)"

# Fire Line - Authorized service
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000007', 'a0000001-0000-0000-0000-000000000004', 'E-One Authorized Service', 'E-One', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000008', 'a0000001-0000-0000-0000-000000000004', 'Ferrara Authorized Service', 'Ferrara Fire Apparatus', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000009', 'a0000001-0000-0000-0000-000000000004', 'KME Authorized Service', 'KME Fire Apparatus', 1)"

# Hughes - Master EVT
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000010', 'a0000001-0000-0000-0000-000000000005', 'Master EVT', 'EVTCC', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000011', 'a0000001-0000-0000-0000-000000000005', 'Pierce Authorized Service', 'Pierce Manufacturing', 1)"

# Priority - EVT Certified
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000012', 'a0000001-0000-0000-0000-000000000006', 'EVT Certified Mechanic', 'EVTCC', 1)"

# Premier - Authorized Service Provider
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000013', 'a0000001-0000-0000-0000-000000000007', 'Authorized Service Provider', 'Multiple Brands', 1)"

# Global Pierce - Authorized
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000014', 'a0000001-0000-0000-0000-000000000008', 'Authorized Pierce Service', 'Pierce Manufacturing', 1)"

# Legacy - NAPA & EVT
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000015', 'a0000001-0000-0000-0000-000000000009', 'NAPA Certified Truck Service', 'NAPA', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000016', 'a0000001-0000-0000-0000-000000000009', 'EVT Certified Technician', 'EVTCC', 1)"

# Bulldog - Authorized
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000017', 'a0000001-0000-0000-0000-000000000010', 'KME Authorized Service', 'KME Fire Apparatus', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000018', 'a0000001-0000-0000-0000-000000000010', 'Ferrara Authorized Service', 'Ferrara Fire Apparatus', 1)"
team-db "INSERT INTO certifications (id, technician_id, certification_name, issuing_body, verified) VALUES ('c0000001-0000-0000-0000-000000000019', 'a0000001-0000-0000-0000-000000000010', 'Braun Authorized Service', 'Braun Ambulances', 1)"

echo ""
echo "=== Verification ==="
echo "Technicians:"
team-db "SELECT id, name, location_city, location_state, CASE WHEN is_mobile THEN 'Mobile' ELSE 'Shop' END as type FROM technicians ORDER BY name"
echo ""
echo "Total specialties:"
team-db "SELECT COUNT(*) as count FROM specialties"
echo ""
echo "Total certifications:"
team-db "SELECT COUNT(*) as count FROM certifications"
echo ""
echo "=== Seed Complete ==="