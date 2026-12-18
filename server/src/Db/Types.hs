{-# LANGUAGE DataKinds     #-}
{-# LANGUAGE TypeOperators #-}
module Db.Types where

-- Публичные модули сущностей экспортируют запросы, которые сами зависят от DB.
-- Для описания базы нужны только схемы.
import           Db.Types.BomItems.Scheme
import           Db.Types.BomVersions.Scheme
import           Db.Types.Clients.Scheme
import           Db.Types.ComponentMovements.Scheme
import           Db.Types.Components.Scheme
import           Db.Types.CustomerOrders.Scheme
import           Db.Types.DeviceModels.Scheme
import           Db.Types.Employees.Scheme
import           Db.Types.EmployeesRoles.Scheme
import           Db.Types.Enums.Scheme
import           Db.Types.OrderLines.Scheme
import           Db.Types.ProductMovements.Scheme
import           Db.Types.ProductionJobs.Scheme
import           Db.Types.PurchaseLines.Scheme
import           Db.Types.Purchases.Scheme
import           Db.Types.QualityChecks.Scheme
import           Db.Types.ReworkJobs.Scheme
import           Db.Types.Roles.Scheme
import           Db.Types.Suppliers.Scheme
import           Db.Types.Units.Scheme
import           Db.Types.UserAccounts.Scheme
import           Db.Types.Views.Scheme

import           Squeal.PostgreSQL

type DB = '["electronics" ::: Electronics]

type Electronics =
  '[ -- Перечисления
     "order_status"            ::: OrderStatusType
   , "purchase_status"         ::: PurchaseStatusType
   , "job_status"              ::: JobStatusType
   , "rework_status"           ::: ReworkStatusType
   , "component_movement_kind" ::: ComponentMovementKindType
   , "product_movement_kind"   ::: ProductMovementKindType
     -- Персонал и доступ
   , "employees"               ::: EmployeeTable
   , "roles"                   ::: RoleTable
   , "employee_roles"          ::: EmployeeRoleTable
   , "user_accounts"           ::: UserAccountTable
     -- Справочники
   , "clients"                 ::: ClientTable
   , "suppliers"               ::: SupplierTable
   , "units"                   ::: UnitTable
   , "components"              ::: ComponentTable
   , "device_models"           ::: DeviceModelTable
   , "bom_versions"            ::: BomVersionTable
   , "bom_items"               ::: BomItemTable
     -- Продажи
   , "customer_orders"         ::: CustomerOrderTable
   , "order_lines"             ::: OrderLineTable
     -- Снабжение
   , "purchases"               ::: PurchaseTable
   , "purchase_lines"          ::: PurchaseLineTable
     -- Производство и качество
   , "production_jobs"         ::: ProductionJobTable
   , "quality_checks"          ::: QualityCheckTable
   , "rework_jobs"             ::: ReworkJobTable
     -- Складской учёт
   , "component_movements"     ::: ComponentMovementTable
   , "product_movements"       ::: ProductMovementTable
     -- Представления
   , "component_stock"         ::: ComponentStockView
   , "order_line_stock"        ::: OrderLineStockView
   , "model_stock"             ::: ModelStockView
   , "purchase_line_progress"  ::: PurchaseLineProgressView
   , "order_totals"            ::: OrderTotalView
   ]
