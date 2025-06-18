-- Create tables
CREATE TABLE "companies" (
    "company_id" bigint NOT NULL,
    "company_name" text NOT NULL,
    PRIMARY KEY ("company_id")
);

CREATE TABLE "user_groups" (
    "id" bigint NOT NULL,
    "name" text NOT NULL UNIQUE,
    PRIMARY KEY ("id")
);

CREATE TABLE "task_groups" (
    "task_type_id" bigint NOT NULL,
    "task_type_name" text NOT NULL,
    "task_type_details" text,
    PRIMARY KEY ("task_type_id")
);

CREATE TABLE "purchase_orders" (
    "po_id" bigint NOT NULL,
    "company_id" bigint NOT NULL,
    "deadline_date" date NOT NULL,
    "status" boolean NOT NULL,
    "price" bigint NOT NULL,
    "created_at" timestamp NOT NULL,
    "updated_at" timestamp NOT NULL,
    PRIMARY KEY ("po_id")
);

CREATE TABLE "drawings" (
    "drawing_id" bigint NOT NULL,
    "po_id" bigint NOT NULL,
    "drawing_name" text NOT NULL,
    "tasks_required" text[] NOT NULL,
    "dispatch" boolean NOT NULL,
    PRIMARY KEY ("drawing_id")
);

CREATE TABLE "users" (
    "user_id" bigint NOT NULL,
    "user_group" bigint NOT NULL,
    "username" text NOT NULL UNIQUE,
    "password_hash" text NOT NULL,
    "phone_number" bigint,
    "created_at" timestamp NOT NULL,
    PRIMARY KEY ("user_id")
);

CREATE TABLE "tasks" (
    "task_id" bigint NOT NULL,
    "type_id" bigint NOT NULL,
    "user_id" bigint NOT NULL,
    "po_id" bigint NOT NULL,
    "drawing_id" bigint NOT NULL,
    "created_at" timestamp NOT NULL,
    "due_date" date NOT NULL,
    "status" boolean NOT NULL,
    "qa_status" boolean NOT NULL,
    "details" text,
    "updated_at" timestamp,
    PRIMARY KEY ("task_id")
);

CREATE TABLE "purchase_order_drawings" (
    "po_id" bigint NOT NULL,
    "drawing_id" bigint NOT NULL,
    PRIMARY KEY ("po_id", "drawing_id")
);

CREATE TABLE "drawing_task_types" (
    "drawing_id" bigint NOT NULL,
    "task_type_id" bigint NOT NULL,
    PRIMARY KEY ("drawing_id", "task_type_id")
);

-- Add foreign key constraints
ALTER TABLE "purchase_orders"
ADD CONSTRAINT "fk_purchase_orders_company_id_companies_company_id" FOREIGN KEY ("company_id") REFERENCES "companies" ("company_id");

ALTER TABLE "drawings"
ADD CONSTRAINT "fk_drawings_po_id_purchase_orders_po_id" FOREIGN KEY ("po_id") REFERENCES "purchase_orders" ("po_id");

ALTER TABLE "users"
ADD CONSTRAINT "fk_users_user_group_user_groups_id" FOREIGN KEY ("user_group") REFERENCES "user_groups" ("id");

ALTER TABLE "tasks"
ADD CONSTRAINT "fk_tasks_type_id_task_groups_task_type_id" FOREIGN KEY ("type_id") REFERENCES "task_groups" ("task_type_id");

ALTER TABLE "tasks"
ADD CONSTRAINT "fk_tasks_user_id_users_user_id" FOREIGN KEY ("user_id") REFERENCES "users" ("user_id");

ALTER TABLE "tasks"
ADD CONSTRAINT "fk_tasks_po_id_purchase_orders_po_id" FOREIGN KEY ("po_id") REFERENCES "purchase_orders" ("po_id");

ALTER TABLE "tasks"
ADD CONSTRAINT "fk_tasks_drawing_id_drawings_drawing_id" FOREIGN KEY ("drawing_id") REFERENCES "drawings" ("drawing_id");

ALTER TABLE "purchase_order_drawings"
ADD CONSTRAINT "fk_purchase_order_drawings_po_id_purchase_orders_po_id" FOREIGN KEY ("po_id") REFERENCES "purchase_orders" ("po_id");

ALTER TABLE "purchase_order_drawings"
ADD CONSTRAINT "fk_purchase_order_drawings_drawing_id_drawings_drawing_id" FOREIGN KEY ("drawing_id") REFERENCES "drawings" ("drawing_id");

ALTER TABLE "drawing_task_types"
ADD CONSTRAINT "fk_drawing_task_types_drawing_id_drawings_drawing_id" FOREIGN KEY ("drawing_id") REFERENCES "drawings" ("drawing_id");

ALTER TABLE "drawing_task_types"
ADD CONSTRAINT "fk_drawing_task_types_task_type_id_task_groups_task_type_id" FOREIGN KEY ("task_type_id") REFERENCES "task_groups" ("task_type_id");