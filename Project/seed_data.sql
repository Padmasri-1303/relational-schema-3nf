INSERT INTO tenants (name, plan) VALUES
('Acme Corp', 'pro'),
('Zenith Labs', 'free'),
('Orbit Tech', 'enterprise');

INSERT INTO roles (role_name) VALUES
('admin'), ('member'), ('viewer');

INSERT INTO users (tenant_id, email, full_name) VALUES
(1, 'ravi@acme.com', 'Ravi Kumar'),
(1, 'priya@acme.com', 'Priya S'),
(1, 'karthik@acme.com', 'Karthik R'),
(2, 'arun@zenith.com', 'Arun M'),
(2, 'meena@zenith.com', 'Meena L'),
(3, 'divya@orbit.com', 'Divya R');

INSERT INTO user_profiles (user_id, phone, city, bio) VALUES
(1, '9876543210', 'Chennai', 'Backend developer'),
(2, '9123456780', 'Puducherry', 'UI designer'),
(3, '9345678120', 'Trichy', 'Frontend developer'),
(4, '9988776655', 'Madurai', 'Project manager'),
(5, '9090909090', 'Salem', 'Tester'),
(6, '9786543210', 'Coimbatore', 'QA lead');

INSERT INTO user_roles (user_id, role_id) VALUES
(1, 1), (1, 2), (2, 2), (3, 3), (4, 1), (5, 2), (6, 1);

INSERT INTO projects (tenant_id, title, start_date, end_date) VALUES
(1, 'Website Revamp', '2026-01-01', '2026-06-30'),
(1, 'Mobile App', '2026-02-01', NULL),
(2, 'CRM Tool', '2026-03-01', NULL),
(3, 'Analytics Dashboard', '2026-04-15', '2026-12-31');

INSERT INTO tasks (project_id, assigned_to, title, status, priority) VALUES
(1, 1, 'Design homepage', 'in_progress', 2),
(1, 2, 'Setup hosting', 'todo', 3),
(2, 1, 'Login screen', 'done', 1),
(2, 3, 'Push notifications', 'todo', 4),
(3, 4, 'Create database', 'todo', 4),
(3, 5, 'Test signup flow', 'in_progress', 2),
(4, 6, 'Build charts', 'todo', 3),
(4, NULL, 'Write documentation', 'todo', 5);