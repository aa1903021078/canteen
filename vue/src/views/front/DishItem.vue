<template>
  <div style="width: 60%; margin: 20px auto">
    <div class="card">
      <div style="display: flex; align-items: center; padding-bottom: 10px; border-bottom: 1px solid #cccccc">
        <div style="flex: 1; font-size: 20px">全部菜品（{{ data.dishItemData.length }}）</div>
        <div style="width: 100px">
          <el-button type="danger" style="border-radius: 20px" @click="createOrders">下单</el-button>
        </div>
      </div>
      <div style="padding: 15px">
        <el-table stripe :data="data.dishItemData" @selection-change="handleSelectionChange">
          <el-table-column type="selection" width="55" />
          <el-table-column prop="dish.img" label="菜品图片">
            <template v-slot="scope">
              <el-image style="width: 60px; height: 40px; border-radius: 5px; display: block" v-if="scope.row.dish.img"
                        :src="scope.row.dish.img" :preview-src-list="[scope.row.dish.img]" preview-teleported></el-image>
            </template>
          </el-table-column>
          <el-table-column prop="dish.name" label="菜品名称" />
          <el-table-column prop="dish.price" label="菜品价格">
            <template v-slot="scope">
              <span style="font-weight: bold; color: red">￥{{scope.row.dish.price}} / 份</span>
            </template>
          </el-table-column>
          <el-table-column prop="num" label="菜品份数">
            <template v-slot="scope">
              <el-input-number v-model="scope.row.num" :min="1" :max="scope.row.dish.num"/>
            </template>
          </el-table-column>
          <el-table-column label="操作" width="150" fixed="right">
            <template v-slot="scope">
              <el-button type="danger" plain @click="del(scope.row.id)">移除点餐</el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage, ElMessageBox} from "element-plus";
import request from "@/utils/request.js";
import {Delete, Edit} from "@element-plus/icons-vue";

const data = reactive({
  user: JSON.parse(localStorage.getItem('xm-user') || '{}'),
  dishItemData: [],
  dishes: []
})

const createOrders = () => {
  if (!data.dishes.length) {
    ElMessage.warning('您还没有勾选任何菜品')
    return
  }
  request.post('/orders/create', data.dishes).then(res => {
    if (res.code === '200') {
      ElMessage.success('下单成功')
      loadDishItem()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
const loadDishItem = () => {
  request.get('/dishItem/selectAll', {
    params: {
      studentId: data.user.id
    }
  }).then(res => {
    if (res.code === '200') {
      data.dishItemData = res.data
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadDishItem()
const del = (id) => {
  ElMessageBox.confirm('这是特色菜哦，您确定移除吗？', '移除确认', { type: 'warning' }).then(res => {
    request.delete('/dishItem/delete/' + id).then(res => {
      if (res.code === '200') {
        ElMessage.success("移除成功")
        loadDishItem()
      } else {
        ElMessage.error(res.msg)
      }
    })
  }).catch(err => {
    console.error(err)
  })
}
const handleSelectionChange = (rows) => {
  data.dishes = rows
}
</script>