<template>
  <div style="width: 60%; margin: 20px auto">
    <div style="margin-bottom: 10px; display: flex; grid-gap: 20px" class="card" v-for="item in data.informationData">
      <img :src="item.img" alt="" style="width: 200px; height: 150px; border-radius: 5px; cursor: pointer" @click="$router.push('/front/informationDetail?id=' + item.id)">
      <div style="flex: 1">
        <div style="font-size: 18px">{{ item.title }}</div>
        <div style="margin-top: 10px; color: #74726b; line-height: 20px; height: 80px" class="line4">{{ item.content }}</div>
        <div style="margin-top: 10px; display: flex; align-items: center">
          <img :src="item.avatar" alt="" style="width: 20px; height: 20px; border-radius: 50%">
          <div style="margin-left: 5px; margin-right: 30px">{{ item.username }}</div>
          <el-icon size="20" style="color: #8a8a8a"><View /></el-icon>
          <div style="margin-left: 5px; color: #8a8a8a">{{ item.num }}</div>
        </div>
      </div>
    </div>
    <div style="margin-top: 20px" v-if="data.total">
      <el-pagination @current-change="loadInformation" background layout="total, prev, pager, next" :page-size="data.pageSize" v-model:current-page="data.pageNum" :total="data.total" />
    </div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";

const data = reactive({
  pageNum: 1,
  pageSize: 5,
  total: 0,
  informationData: []
})

const loadInformation = () => {
  request.get('/information/selectPage', {
    params: {
      pageNum: data.pageNum,
      pageSize: data.pageSize,
    }
  }).then(res => {
    if (res.code === '200') {
      data.informationData = res.data.list
      data.total = res.data.total
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadInformation()
</script>