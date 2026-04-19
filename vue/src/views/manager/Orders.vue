<template>
  <div>
    <div class="card" style="margin-bottom: 5px">
      <el-input v-model="data.studentName" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入学生姓名查询"></el-input>
      <el-input v-model="data.orderNo" prefix-icon="Search" style="width: 240px; margin-right: 10px" placeholder="请输入订单编号查询"></el-input>
      <el-button type="info" plain @click="load">查询</el-button>
      <el-button type="warning" plain style="margin: 0 10px" @click="reset">重置</el-button>
    </div>
    <div class="card" style="margin-bottom: 5px">
      <el-button type="danger" plain @click="delBatch">批量删除</el-button>
    </div>

    <div class="card" style="margin-bottom: 5px">
      <el-table stripe :data="data.tableData" @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55" />
        <el-table-column prop="studentName" label="学生姓名" width="100" />
        <el-table-column prop="orderNo" label="订单号" width="150" />
        <el-table-column prop="createTime" label="下单时间" width="180" />
        <el-table-column prop="payTime" label="支付时间" width="180" />
        <el-table-column prop="payNo" label="支付单号" show-overflow-tooltip />
        <el-table-column prop="payType" label="支付方式">
          <template v-slot="scope">
            <el-tag v-if="scope.row.payType === '微信'" type="success">{{ scope.row.payType }}</el-tag>
            <el-tag v-if="scope.row.payType === '支付宝'" type="info">{{ scope.row.payType }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="price" label="订单价格">
          <template v-slot="scope">
            <span style="color: red">￥{{ scope.row.price }}</span>
          </template>
        </el-table-column>
        <el-table-column prop="status" label="订单状态">
          <template v-slot="scope">
            <el-tag v-if="scope.row.status === '待支付'" type="danger">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已支付'" type="success">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已上餐'" type="primary">{{ scope.row.status }}</el-tag>
            <el-tag v-if="scope.row.status === '已完成'" type="info">{{ scope.row.status }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="订单详情">
          <template v-slot="scope">
            <el-tag type="primary" style="cursor: pointer" @click="loadDetail(scope.row.id, scope.row.status)">查看详情</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template v-slot="scope">
            <el-button type="success" v-if="scope.row.status === '已支付'" plain @click="changeStatus(scope.row, '已上餐')">上餐</el-button>
            <el-button type="danger" plain @click="del(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>
    <div class="card" v-if="data.total">
      <el-pagination @current-change="load" background layout="prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>

    <el-dialog title="订单详情" v-model="data.itemVisible" width="40%" destroy-on-close>
      <el-table stripe :data="data.ordersItemData">
        <el-table-column prop="dish.name" label="菜品名称" />
        <el-table-column prop="dish.img" label="菜品图片">
          <template v-slot="scope">
            <el-image style="width: 60px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.dish.img"
                      :src="scope.row.dish.img" :preview-src-list="[scope.row.dish.img]" preview-teleported></el-image>
          </template>
        </el-table-column>
        <el-table-column prop="dish.price" label="菜品价格">
          <template v-slot="scope">
            <span style="font-weight: bold; color: red">￥{{scope.row.dish.price}}</span>
          </template>
        </el-table-column>
        <el-table-column prop="num" label="菜品份数">
          <template v-slot="scope">
            x{{scope.row.num}}
          </template>
        </el-table-column>
      </el-table>
    </el-dialog>
  </div>
</template>

<script setup>

import {reactive} from "vue";
import request from "@/utils/request.js";
import {ElMessage, ElMessageBox} from "element-plus";
import {Delete, Edit} from "@element-plus/icons-vue";


const data = reactive({
  formVisible: false,
  form: {},
  tableData: [],
  pageNum: 1,
  pageSize: 10,
  total: 0,
  orderNo: null,
  studentName: null,
  ids: [],
  ordersItemData: [],
  status: null,
  itemVisible: false,
})

const changeStatus = (row, status) => {
  data.form = JSON.parse(JSON.stringify(row))
  data.form.status = status
  update()
}
const loadDetail = (orderId, status) => {
  request.get('/ordersItem/selectAll', {
    params: {
      orderId: orderId
    }
  }).then(res => {
    if (res.code === '200') {
      data.ordersItemData = res.data
      data.status = status
      data.itemVisible = true
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const load = () => {
  request.get('/orders/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      orderNo: data.orderNo,
      studentName: data.studentName
    }
  }).then(res => {
    if (res.code === '200') {
      data.tableData = res.data?.list || []
      data.total = res.data?.total
    }
  })
}
const update = () => {
  request.put('/orders/update', data.form).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      data.formVisible = false
      load()
    }
  })
}

const del = (id) => {
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete('/orders/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("删除成功")
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const delBatch = () => {
  if (!data.ids.length) {
    ElMessage.warning("请选择数据")
    return
  }
  ElMessageBox.confirm('删除后数据无法恢复，您确定删除吗？', '删除确认', { type: 'warning' }).then(res => {
    request.delete("/orders/delete/batch", {data: data.ids}).then(res => {
      if (res.code === '200') {
        ElMessage.success('操作成功')
        load()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const handleSelectionChange = (rows) => {
  data.ids = rows.map(v => v.id)
}

const reset = () => {
  data.orderNo = null
  data.studentName = null
  load()
}

load()
</script>