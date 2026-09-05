-- CreateTable
CREATE TABLE "User" (
    "user_id" UUID NOT NULL DEFAULT uuid_generate_v4(),
    "email" TEXT NOT NULL,
    "password_hash" TEXT NOT NULL,
    "full_name" TEXT,
    "role" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "Menu" (
    "item_id" UUID NOT NULL DEFAULT uuid_generate_v4(),
    "vendor_id" UUID,
    "item_name" TEXT NOT NULL,
    "description" TEXT,
    "price" DECIMAL(65,30),
    "is_available" BOOLEAN NOT NULL DEFAULT true,
    "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Menu_pkey" PRIMARY KEY ("item_id")
);

-- CreateTable
CREATE TABLE "Token" (
    "token_id" UUID NOT NULL DEFAULT uuid_generate_v4(),
    "student_id" UUID,
    "item_id" UUID,
    "token_code" TEXT NOT NULL,
    "qr_hash" TEXT,
    "queue_number" INTEGER,
    "status" TEXT NOT NULL,
    "estimated_wait_min" INTEGER,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Token_pkey" PRIMARY KEY ("token_id")
);

-- CreateTable
CREATE TABLE "Shuttle" (
    "shuttle_id" UUID NOT NULL DEFAULT uuid_generate_v4(),
    "driver_id" UUID,
    "shuttle_name" TEXT,
    "route_code" TEXT,
    "current_lat" DOUBLE PRECISION,
    "current_lng" DOUBLE PRECISION,
    "last_ping_at" TIMESTAMP(3),

    CONSTRAINT "Shuttle_pkey" PRIMARY KEY ("shuttle_id")
);

-- CreateTable
CREATE TABLE "Room" (
    "room_id" UUID NOT NULL DEFAULT uuid_generate_v4(),
    "updated_by_admin" UUID,
    "module_code" TEXT,
    "original_room" TEXT,
    "new_room" TEXT,
    "effective_date" DATE,
    "reason" TEXT,
    "broadcast_at" TIMESTAMP(3),

    CONSTRAINT "Room_pkey" PRIMARY KEY ("room_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Token_token_code_key" ON "Token"("token_code");

-- AddForeignKey
ALTER TABLE "Menu" ADD CONSTRAINT "Menu_vendor_id_fkey" FOREIGN KEY ("vendor_id") REFERENCES "User"("user_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Token" ADD CONSTRAINT "Token_student_id_fkey" FOREIGN KEY ("student_id") REFERENCES "User"("user_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Token" ADD CONSTRAINT "Token_item_id_fkey" FOREIGN KEY ("item_id") REFERENCES "Menu"("item_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Shuttle" ADD CONSTRAINT "Shuttle_driver_id_fkey" FOREIGN KEY ("driver_id") REFERENCES "User"("user_id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Room" ADD CONSTRAINT "Room_updated_by_admin_fkey" FOREIGN KEY ("updated_by_admin") REFERENCES "User"("user_id") ON DELETE SET NULL ON UPDATE CASCADE;
