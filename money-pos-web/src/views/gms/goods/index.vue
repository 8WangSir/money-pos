<template>
  <PageWrapper class="premium-page-container">
    <div class="premium-page-inner">
      <div class="page-luxury-header">
        <div class="header-title-zone">
          <span class="main-title">商品管理</span>
          <span class="sub-title">GOODS MANAGEMENT SYSTEM</span>
        </div>
        <div class="header-decor-line"></div>
      </div>

      <div class="flex flex-col lg:flex-row gap-6 items-start">
        <div class="w-full lg:w-2/12 hidden lg:block luxury-category-card">
          <div class="category-header">
            <i class="ti ti-folders category-icon"></i>
            <span>商品分类</span>
          </div>
          <GoodsCategory @node-click="selectGoodsCategory" class="custom-category-tree" />
        </div>

        <div class="grid gap-6 flex-1 w-full">
          <div class="luxury-search-card">
            <MoneyRR :money-crud="moneyCrud" class="custom-money-rr">
              <el-input
                  v-model="moneyCrud.query.barcode"
                  placeholder="条码"
                  class="luxury-search-input"
                  @keyup.enter.native="moneyCrud.doQuery"
              />
              <el-input
                  v-model="moneyCrud.query.name"
                  placeholder="商品名称"
                  class="luxury-search-input"
                  @keyup.enter.native="moneyCrud.doQuery"
              />
              <el-select
                  v-model="moneyCrud.query.brandId"
                  clearable
                  placeholder="选择品牌"
                  class="luxury-search-select"
                  @change="moneyCrud.doQuery"
              >
                <el-option
                    v-for="item in brands"
                    :key="item.value"
                    :label="item.label"
                    :value="item.value"
                />
              </el-select>
              <el-select
                  v-model="moneyCrud.query.categoryId"
                  clearable
                  placeholder="选择分类"
                  class="luxury-search-select md:!hidden"
                  @change="moneyCrud.doQuery"
              >
                <el-option
                    v-for="item in categories"
                    :key="item.value"
                    :label="item.label"
                    :value="item.value"
                />
              </el-select>
              <el-select
                  v-model="moneyCrud.query.status"
                  clearable
                  placeholder="商品状态"
                  class="luxury-search-select"
                  @change="moneyCrud.doQuery"
              >
                <el-option
                    v-for="item in dict.goodsStatus"
                    :key="item.value"
                    :label="item.desc"
                    :value="item.value"
                />
              </el-select>
            </MoneyRR>
          </div>

          <div class="luxury-table-card">
            <div class="action-bar-wrapper">
              <MoneyCUD :money-crud="moneyCrud" class="custom-money-cud" />
            </div>

            <div class="table-render-zone">
              <MoneyCrudTable :money-crud="moneyCrud" class="custom-crud-table">
                <template #pic="{scope}">
                  <div class="table-img-wrapper">
                    <el-image
                        class="luxury-table-img"
                        preview-teleported
                        :src="$money.getOssUrl(scope.row.pic)"
                        :preview-src-list="[$money.getOssUrl(scope.row.pic)]"
                        fit="cover"
                    />
                  </div>
                </template>

                <template #brand="{scope}">
                  <span class="brand-text-label">{{ brandsKv[scope.row.brandId] || '—' }}</span>
                </template>

                <template #status="{scope}">
                  <span class="status-custom-badge" :class="scope.row.status?.toLowerCase() || 'sale'">
                    {{ dict.goodsStatusKv[scope.row.status] }}
                  </span>
                </template>

                <template #stock="{scope}">
                  <div class="inline-edit-stock-cell">
                    <el-input
                        v-if="editCell.id === scope.row.id"
                        v-model="scope.row.stock"
                        class="inline-stock-input"
                        @change="value => updateCell(value, scope.row)"
                        @focusout="updateCell(null, scope.row)"
                    />
                    <span
                        v-else
                        class="inline-stock-trigger"
                        @click="startEditCell(scope.row.id, 'stock', scope.row.stock)"
                    >
                      {{ scope.row.stock }}
                      <i class="ti ti-edit-circle inline-edit-icon"></i>
                    </span>
                  </div>
                </template>

                <template #opt="{scope}">
                  <div class="table-opt-actions">
                    <MoneyUD :money-crud="moneyCrud" :scope="scope" class="custom-money-ud" />
                  </div>
                </template>
              </MoneyCrudTable>
            </div>
          </div>

          <MoneyForm :money-crud="moneyCrud" :rules="rules" :dialog-class="'!w-11/12 md:!w-6/12 !mt-12 premium-form-dialog'">
            <el-form-item label="商品图片" prop="pic" class="premium-form-item full-width-upload">
              <el-upload class="avatar-uploader-luxury" :auto-upload="false" :show-file-list="false" accept="image/*" :on-change="handlePicSuccess">
                <div v-if="moneyCrud.form.pic" class="luxury-preview-box">
                  <img :src="$money.getOssUrl(moneyCrud.form.pic)" class="preview-img" alt="pic">
                  <div class="upload-mask-overlay"><i class="ti ti-camera"></i>更换图片</div>
                </div>
                <div v-else class="luxury-upload-placeholder">
                  <svg class="placeholder-svg-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M2.25 15.75l5.159-5.159a2.25 2.25 0 013.182 0l5.159 5.159m-1.5-1.5l1.409-1.409a2.25 2.25 0 013.182 0l2.909 2.909m-18 3.75h16.5a1.5 1.5 0 001.5-1.5V6a1.5 1.5 0 00-1.5-1.5H3.75A1.5 1.5 0 002.25 6v12a1.5 1.5 0 001.5 1.5zm10.5-11.25h.008v.008h-.008V8.25zm.375 0a.375.375 0 11-.75 0 .375.375 0 01.75 0z"/>
                  </svg>
                  <span class="upload-tip-text">上传商品主图</span>
                </div>
              </el-upload>
            </el-form-item>

            <div class="form-grid-row">
              <el-form-item label="商品条码" prop="barcode" class="premium-form-item">
                <el-input v-model.trim="moneyCrud.form.barcode" placeholder="请输入或扫描条码" />
              </el-form-item>
              <el-form-item label="商品名称" prop="name" class="premium-form-item">
                <el-input v-model.trim="moneyCrud.form.name" placeholder="请输入商品全称" />
              </el-form-item>
            </div>

            <div class="form-grid-row">
              <el-form-item label="原始进价" prop="purchasePrice" class="premium-form-item">
                <el-input v-model="moneyCrud.form.purchasePrice" placeholder="0.00" />
              </el-form-item>
              <el-form-item label="标准售价" prop="salePrice" class="premium-form-item">
                <el-input v-model="moneyCrud.form.salePrice" placeholder="0.00" @input="computeVipPrice" />
              </el-form-item>
            </div>

            <div class="form-grid-row">
              <el-form-item label="可抵用券" prop="coupon" class="premium-form-item">
                <el-input v-model="moneyCrud.form.coupon" placeholder="0.00" @input="computeVipPrice" />
              </el-form-item>
              <el-form-item label="专属会员价" prop="vipPrice" class="premium-form-item">
                <el-input v-model="moneyCrud.form.vipPrice" placeholder="自动计算或指定" />
              </el-form-item>
            </div>

            <div class="form-grid-row">
              <el-form-item label="销售状态" prop="status" class="premium-form-item">
                <el-select v-model="moneyCrud.form.status" placeholder="请选择状态" class="w-full">
                  <el-option v-for="item in dict.goodsStatus" :key="item.value" :label="item.desc" :value="item.value" />
                </el-select>
              </el-form-item>
              <el-form-item label="当前库存" prop="stock" class="premium-form-item">
                <ComputeInput v-model="moneyCrud.form.stock" />
              </el-form-item>
            </div>

            <div class="form-grid-row">
              <el-form-item label="所属品牌" prop="brandId" class="premium-form-item">
                <el-select v-model="moneyCrud.form.brandId" class="w-full" placeholder="请选择品牌" clearable>
                  <el-option v-for="item in brands" :key="item.value" :label="item.label" :value="item.value" />
                </el-select>
              </el-form-item>
              <el-form-item label="所属分类" prop="categoryId" class="premium-form-item">
                <el-select v-model="moneyCrud.form.categoryId" class="w-full" placeholder="请选择分类" clearable>
                  <el-option v-for="item in categories" :key="item.value" :label="item.label" :value="item.value" />
                </el-select>
              </el-form-item>
            </div>

            <div class="form-grid-row">
              <el-form-item label="计件单位" prop="unit" class="premium-form-item">
                <el-input v-model.trim="moneyCrud.form.unit" placeholder="如: 瓶 / 盒 / 次" />
              </el-form-item>
              <el-form-item label="规格说明" prop="size" class="premium-form-item">
                <el-input v-model.trim="moneyCrud.form.size" placeholder="如: 100ml / 500g" />
              </el-form-item>
            </div>

            <el-form-item label="商品核心描述" class="premium-form-item">
              <el-input v-model.trim="moneyCrud.form.description" type="textarea" :rows="3" maxlength="250" show-word-limit placeholder="描述该商品的护理核心功效、适用肤质或服务细节..." />
            </el-form-item>
          </MoneyForm>
        </div>
      </div>
    </div>
  </PageWrapper>
</template>

<script setup>
import PageWrapper from "@/components/PageWrapper.vue";
import MoneyCrud from '@/components/crud/MoneyCrud.js'
import MoneyCrudTable from "@/components/crud/MoneyCrudTable.vue";
import MoneyRR from "@/components/crud/MoneyRR.vue";
import MoneyCUD from "@/components/crud/MoneyCUD.vue";
import MoneyUD from "@/components/crud/MoneyUD.vue";
import MoneyForm from "@/components/crud/MoneyForm.vue";
import ComputeInput from "@/components/ComputeInput.vue";
import GoodsCategory from "@/views/gms/goods/GoodsCategory.vue";

import {ref} from "vue";
import {useUserStore} from "@/store/index.js";
import NP from 'number-precision'
import brandApi from "@/api/gms/brand.js"
import goodsApi from "@/api/gms/goods.js"
import dictApi from "@/api/system/dict.js";
import goodsCategoryApi from "@/api/gms/goodsCategory.js";

const userStore = useUserStore()
const columns = [
  {prop: 'pic', label: '图片', show: true, width: 80, align: 'center'},
  {prop: 'barcode', label: '条码', width: 140},
  {prop: 'brand', label: '品牌', show: true},
  {prop: 'name', label: '名称', width: 160},
  {prop: 'status', label: '状态', align: 'center', width: 100},
  {prop: 'salePrice', label: '售价'},
  {prop: 'vipPrice', label: '会员价'},
  {prop: 'coupon', label: '用券'},
  {prop: 'purchasePrice', label: '进价'},
  {prop: 'stock', label: '库存', align: 'center'},
  {prop: 'sales', label: '销量', sortable: 'custom', align: 'center'},
  {prop: 'unit', label: '单位', show: false},
  {prop: 'size', label: '规格', show: false},
  {prop: 'createTime', label: '创建时间', width: 180, show: false},
  {prop: 'updateTime', label: '更新时间', width: 180, show: false},
  {prop: 'description', label: '描述', show: false},
  {
    prop: 'opt',
    label: '操作',
    width: 130,
    align: 'center',
    fixed: 'right',
    showOverflowTooltip: false,
    isMoneyUD: true
  },
]
const rules = {
  barcode: [
    {required: true, message: '请输入条码'}
  ],
  name: [
    {required: true, message: '请输入名称'}
  ],
  purchasePrice: [
    {required: true, message: '请输入进价'},
    {pattern: /^(0|[1-9]\d*)(\.\d+)?$/, message: '仅支持0和正数'}
  ],
  salePrice: [
    {required: true, message: '请输入售价'},
    {pattern: /^[1-9]\d*(\.\d+)?$/, message: '仅支持正数'}
  ],
  coupon: [
    {required: true, message: '请输入用券'},
    {pattern: /^(0|[1-9]\d*)(\.\d+)?$/, message: '仅支持0和正数'}
  ],
  vipPrice: [
    {required: true, message: '请输入会员价'},
    {pattern: /^[1-9]\d*(\.\d+)?$/, message: '仅支持正数'}
  ],
  stock: [
    {required: true, message: '请输入库存'},
    {pattern: /^(0|[1-9]\d*)$/, message: '仅支持0和正整数'}
  ],
  status: [
    {required: true, message: '请选择状态'}
  ]
}
const moneyCrud = ref(new MoneyCrud({
  columns,
  crudMethod: goodsApi,
  optShow: {
    checkbox: userStore.hasPermission(['gmsGoods:edit', 'gmsGoods:del']),
    add: userStore.hasPermission('gmsGoods:add'),
    edit: userStore.hasPermission('gmsGoods:edit'),
    del: userStore.hasPermission('gmsGoods:del')
  },
  defaultForm: {
    status: 'SALE',
    stock: 0
  }
}))
const dict = ref({})
const brands = ref([])
const brandsKv = ref({})
const categories = ref([])
moneyCrud.value.init(moneyCrud, async () => {
  brands.value = await brandApi.getSelect().then(res => res.data)
  brands.value.forEach(e => {
    brandsKv.value[e.value] = e.label
  })
  categories.value = await goodsCategoryApi.getSelect().then(res => res.data)
  dict.value = await dictApi.loadDict(["goodsStatus"])
})

function selectGoodsCategory(data) {
  moneyCrud.value.query.categoryId = data.id !== 0 ? data.id : null
  moneyCrud.value.doQuery()
}

function handlePicSuccess(file) {
  moneyCrud.value.form.pic = URL.createObjectURL(file.raw)
  moneyCrud.value.form.picFile = file.raw
}

function computeVipPrice() {
  if(moneyCrud.value.form.salePrice && moneyCrud.value.form.coupon !== undefined) {
    moneyCrud.value.form.vipPrice = NP.minus(moneyCrud.value.form.salePrice, moneyCrud.value.form.coupon)
  }
}

// 编辑单元格
const editCell = ref({})

function startEditCell(id, field, origin) {
  editCell.value.id = id
  editCell.value.field = field
  editCell.value.origin = origin
}

function updateCell(value, row) {
  if (value === editCell.value.origin || !/^\d+$/.test(value)) {
    row[editCell.value.field] = editCell.value.origin
    editCell.value = {}
    return
  }
  goodsApi.edit({
    id: row.id,
    [editCell.value.field]: value
  }).then(() => moneyCrud.value.messageOk())
      .catch(() => row[editCell.value.field] = editCell.value.origin)
  editCell.value = {}
}
</script>

<style scoped>
/* 延续登录页的极淡莹蓝白底色 */
.premium-page-container {
  background-color: #f4f8fa !important;
  min-height: 100vh;
}

.premium-page-inner {
  padding: 24px;
}

/* 顶栏高精大题头 */
.page-luxury-header {
  display: flex;
  flex-direction: column;
  gap: 4px;
  margin-bottom: 24px;
}
.main-title {
  font-size: 20px;
  font-weight: 500;
  color: #0f172a;
  letter-spacing: 1px;
}
.sub-title {
  font-size: 10px;
  color: #94a3b8;
  letter-spacing: 2px;
}
.header-decor-line {
  width: 40px;
  height: 3px;
  background: linear-gradient(90deg, #1D9E75, rgba(29, 158, 117, 0));
  border-radius: 2px;
  margin-top: 4px;
}

/* 左侧：分类树面板轻奢化 */
.luxury-category-card {
  background: rgba(255, 255, 255, 0.9);
  border: 1px solid #e2e8f0;
  border-radius: 18px;
  padding: 16px;
  box-shadow: 0 10px 30px rgba(29, 158, 117, 0.02);
}
.category-header {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 600;
  color: #334155;
  padding-bottom: 12px;
  margin-bottom: 12px;
  border-bottom: 1px solid #f1f5f9;
}
.category-icon {
  color: #1D9E75;
  font-size: 16px;
}

/* 深度订制左侧分类树子节点样式 */
.custom-category-tree :deep(.el-tree-node__content) {
  height: 38px !important;
  border-radius: 8px;
  margin: 2px 0;
  transition: all 0.2s ease;
}
.custom-category-tree :deep(.el-tree-node__content:hover) {
  background-color: #f6fdf9 !important;
  color: #1D9E75;
}
.custom-category-tree :deep(.el-tree-node.is-current > .el-tree-node__content) {
  background-color: #e6f7f1 !important;
  color: #0F6E56 !important;
  font-weight: 600;
  border-left: 3px solid #1D9E75;
}

/* 模块一：轻奢搜索卡片 */
.luxury-search-card {
  background: rgba(255, 255, 255, 0.85);
  border: 1px solid rgba(255, 255, 255, 0.9);
  border-radius: 18px;
  padding: 20px 24px;
  box-shadow: 0 10px 30px rgba(29, 158, 117, 0.03);
  backdrop-filter: blur(15px);
}

.luxury-search-input,
.luxury-search-select {
  margin-right: 12px;
  margin-bottom: 8px;
}

.luxury-search-input :deep(.el-input__wrapper),
.luxury-search-select :deep(.el-input__wrapper) {
  background: rgba(248, 250, 252, 0.8) !important;
  border: 1px solid #e2e8f0 !important;
  border-radius: 10px !important;
  box-shadow: none !important;
  transition: all 0.3s ease;
}

.luxury-search-input :deep(.el-input__wrapper:hover),
.luxury-search-select :deep(.el-input__wrapper:hover) {
  border-color: #cbd5e1 !important;
  background: #fff !important;
}

.luxury-search-input :deep(.el-input__wrapper:focus-within),
.luxury-search-select :deep(.el-input__wrapper:focus-within) {
  border-color: #1D9E75 !important;
  background: #fff !important;
  box-shadow: 0 0 0 3px rgba(29, 158, 117, 0.08) !important;
}

/* 覆写检索区的搜索/重置动作 */
.custom-money-rr :deep(.el-button) {
  border-radius: 10px !important;
  padding: 8px 18px !important;
  transition: all 0.3s ease;
}

/* 搜索按钮 - 使用优雅的绿色渐变 */
.custom-money-rr :deep(.el-button--success) {
  background: linear-gradient(135deg, #1D9E75 0%, #0F6E56 100%) !important;
  border: none !important;
  color: #ffffff !important;
  box-shadow: 0 4px 12px rgba(29, 158, 117, 0.2);
}

.custom-money-rr :deep(.el-button--success:hover) {
  background: linear-gradient(135deg, #2DB88A 0%, #1D9E75 100%) !important;
  box-shadow: 0 6px 16px rgba(29, 158, 117, 0.3);
  transform: translateY(-1px);
}

.custom-money-rr :deep(.el-button--warning) {
  background: #ffffff !important;
  border: 1px solid #d1d5db !important;
  color: #6b7280 !important;
}

.custom-money-rr :deep(.el-button--warning:hover) {
  background: #f9fafb !important;
  border-color: #9ca3af !important;
  color: #374151 !important;
}

/* 模块二：高级数据与操作卡片 */
.luxury-table-card {
  background: #ffffff;
  border: 1px solid #e2e8f0;
  border-radius: 20px;
  padding: 24px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.02);
}

.action-bar-wrapper {
  margin-bottom: 20px;
  padding-bottom: 16px;
  border-bottom: 1px solid #f1f5f9;
}

/* 功能控制组 */
.custom-money-cud :deep(.el-button) {
  border-radius: 10px !important;
  font-weight: 500 !important;
  padding: 9px 20px !important;
  transition: all 0.2s ease;
}

/* 新增按钮 - 使用浅绿色背景 */
.custom-money-cud :deep(.el-button--primary) {
  background: #e6f7f1 !important;
  border: 1px solid #b8e0d2 !important;
  color: #1D9E75 !important;
}

.custom-money-cud :deep(.el-button--primary:hover) {
  background: #1D9E75 !important;
  border-color: #1D9E75 !important;
  color: #ffffff !important;
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(29, 158, 117, 0.2);
}

/* 表格主体高定设计 */
.table-render-zone :deep(.el-table) {
  --el-table-border-color: #f1f5f9;
  --el-table-header-bg-color: #f8fafc;
  border-radius: 12px;
  overflow: hidden;
}
.table-render-zone :deep(.el-table__row) {
  height: 56px;
}
.table-render-zone :deep(.el-table__row:hover > td.el-table__cell) {
  background-color: #f6fdf9 !important;
}

/* 图片缩略图容器美化 */
.table-img-wrapper {
  display: flex;
  justify-content: center;
  align-items: center;
}
.luxury-table-img {
  width: 38px;
  height: 38px;
  border-radius: 8px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.06);
  border: 1px solid #e2e8f0;
}

/* 行内微标签 */
.brand-text-label {
  color: #475569;
  font-weight: 500;
}

/* 状态定制标签 */
.status-custom-badge {
  display: inline-block;
  padding: 4px 10px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 500;
  background-color: #e6f7f1;
  color: #0F6E56;
}
.status-custom-badge.sold_out {
  background-color: #ffedd5;
  color: #ea580c;
}
.status-custom-badge.un_shelve {
  background-color: #f1f5f9;
  color: #64748b;
}

/* 行内可编辑单元格美化 */
.inline-edit-stock-cell {
  display: flex;
  justify-content: center;
  align-items: center;
}
.inline-stock-trigger {
  cursor: pointer;
  padding: 4px 12px;
  border-radius: 6px;
  transition: all 0.2s;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}
.inline-stock-trigger:hover {
  background: #f1f5f9;
  color: #1D9E75;
}
.inline-edit-icon {
  font-size: 13px;
  opacity: 0;
  transition: opacity 0.2s;
}
.inline-stock-trigger:hover .inline-edit-icon {
  opacity: 1;
}
.inline-stock-input :deep(.el-input__wrapper) {
  padding: 0 8px;
  height: 28px;
  width: 60px;
  border-radius: 6px;
}

/* 底部操作按钮 */
.custom-money-ud :deep(.el-button) {
  padding: 6px !important;
  border-radius: 8px !important;
}

/* 编辑按钮 - 浅绿色 */
.custom-money-ud :deep(.el-button--primary) {
  background: #e6f7f1 !important;
  border: 1px solid #b8e0d2 !important;
  color: #1D9E75 !important;
}
.custom-money-ud :deep(.el-button--primary:hover) {
  background: #1D9E75 !important;
  border-color: #1D9E75 !important;
  color: #ffffff !important;
}

/* 删除按钮 - 浅红色 */
.custom-money-ud :deep(.el-button--danger) {
  background: #fff5f5 !important;
  border: 1px solid #fee2e2 !important;
  color: #e11d48 !important;
}
.custom-money-ud :deep(.el-button--danger:hover) {
  background: #e11d48 !important;
  border-color: #e11d48 !important;
  color: #ffffff !important;
}

/* 分页组件重绘 */
.table-render-zone :deep(.el-pagination) {
  margin-top: 24px;
  justify-content: flex-end;
}
.table-render-zone :deep(.el-pager li.is-active) {
  background-color: #1D9E75 !important;
  border-radius: 8px;
  color: #fff !important;
}
.table-render-zone :deep(.el-pager li:hover) {
  color: #1D9E75 !important;
}

/* 弹窗高定表单设计 */
.premium-form-dialog :deep(.el-dialog) {
  border-radius: 24px;
  overflow: hidden;
}
.form-grid-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
}
@media (max-width: 768px) {
  .form-grid-row {
    grid-template-columns: 1fr;
    gap: 0;
  }
}

.premium-form-item :deep(.el-form-item__label) {
  font-weight: 500;
  color: #334155;
  margin-bottom: 4px;
}
.premium-form-item :deep(.el-input__wrapper),
.premium-form-item :deep(.el-textarea__inner) {
  border-radius: 12px !important;
  background-color: #f8fafc;
  border: 1px solid #e2e8f0;
  box-shadow: none !important;
  transition: all 0.3s;
}
.premium-form-item :deep(.el-input__wrapper:focus-within),
.premium-form-item :deep(.el-textarea__inner:focus) {
  border-color: #1D9E75 !important;
  background-color: #fff;
  box-shadow: 0 0 0 4px rgba(29, 158, 117, 0.1) !important;
}

/* 商品主图上传组美化 */
.full-width-upload :deep(.el-form-item__content) {
  display: block;
}
.avatar-uploader-luxury {
  width: 100%;
}
.luxury-upload-placeholder {
  width: 110px;
  height: 110px;
  border: 1px dashed #cbd5e1;
  border-radius: 16px;
  background-color: #f8fafc;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition: all 0.3s;
}
.luxury-upload-placeholder:hover {
  border-color: #1D9E75;
  background-color: #f6fdf9;
  color: #1D9E75;
}
.placeholder-svg-icon {
  width: 32px;
  height: 32px;
  color: #94a3b8;
  transition: color 0.3s;
}
.luxury-upload-placeholder:hover .placeholder-svg-icon {
  color: #1D9E75;
}
.uploader-icon-center {
  font-size: 20px;
  color: #64748b;
}
.luxury-upload-placeholder:hover .uploader-icon-center {
  color: #1D9E75;
}
.upload-tip-text {
  font-size: 11px;
  color: #94a3b8;
}

.luxury-preview-box {
  position: relative;
  width: 110px;
  height: 110px;
  border-radius: 16px;
  overflow: hidden;
  border: 1px solid #e2e8f0;
  cursor: pointer;
}
.preview-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.upload-mask-overlay {
  position: absolute;
  inset: 0;
  background: rgba(15, 23, 42, 0.6);
  color: #fff;
  font-size: 11px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  gap: 4px;
  opacity: 0;
  transition: opacity 0.25s ease;
}
.luxury-preview-box:hover .upload-mask-overlay {
  opacity: 1;
}
</style>
