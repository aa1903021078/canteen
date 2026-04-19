<template>
  <div style="width: 70%; margin: 20px auto">
    <div style="font-size: 18px">搜索"{{ data.name }}"的结果：</div>
    <div style="margin-top: 20px">
      <el-row :gutter="20">
        <el-col :span="6" v-for="item in data.dishData" style="margin-bottom: 10px">
          <div class="front_card">
            <img @click="$router.push('/front/dishDetail?id=' + item.id)" :src="item.img" alt="" style="width: 100%; height: 200px; border-top-left-radius: 5px; border-top-right-radius: 5px; cursor: pointer">
            <div style="padding: 10px">
              <div style="font-size: 18px">{{item.name}}</div>
              <div style="margin-top: 5px; line-height: 20px; height: 40px; color: #666666; text-align: justify" class="line2">{{item.content}}</div>
              <div style="margin-top: 5px; display: flex; align-items: center">
                <div style="width: 60px; font-size: 25px; color: red">￥{{item.price}}</div>
                <div style="flex: 1; text-align: right">剩余：{{item.num}} 份</div>
              </div>
            </div>
          </div>
        </el-col>
      </el-row>
    </div>
    <div style="margin-top: 20px" v-if="data.total">
      <el-pagination @current-change="search" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";
import router from "@/router/index.js";

const data = reactive({
  name: router.currentRoute.value.query.name,
  pageNum: 1,
  pageSize: 4,
  total: 0,
  dishData: []
})
const addSearchName = () => {
  request.post('/search/add', {
    name: data.name
  }).then(res => {
    if (res.code !== '200') {
      ElMessage.error(res.msg)
    }
  })
}
const search = () => {
  request.get('/dish/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
      name: data.name
    }
  }).then(res => {
    if (res.code === '200') {
      data.dishData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
search()
addSearchName()
</script>