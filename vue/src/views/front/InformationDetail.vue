<template>
  <div style="width: 50%; margin: 30px auto">
    <div style="font-size: 18px; font-weight: bold; text-align: center">{{ data.information.title }}</div>
    <div style="margin-top: 20px; display: flex; align-items: center; justify-content: center; color: #666666">
      <div>发布人：{{ data.information.username }}</div>
      <div style="margin: 0 30px">{{ data.information.time }}</div>
      <el-icon size="20"><View /></el-icon>
      <div style="margin-left: 5px">{{ data.information.num }}</div>
    </div>
    <div style="margin-top: 50px" v-html="data.information.content"></div>
  </div>
</template>
<script setup>
import {reactive} from "vue";
import {ElMessage} from "element-plus";
import request from "@/utils/request.js";
import router from "@/router/index.js";

const data = reactive({
  informationId: router.currentRoute.value.query.id,
  information: {}
})

const updateNum = () => {
  data.information.num = data.information.num + 1
  request.put('/information/update', data.information)
}

const loadInformation = () => {
  data.informationId = router.currentRoute.value.query.id
  request.get('/information/selectById/' + data.informationId).then(res => {
    if (res.code === '200') {
      data.information = res.data
      updateNum()
    } else {
      ElMessage.error(res.msg)
    }
  })
}
loadInformation()
</script>