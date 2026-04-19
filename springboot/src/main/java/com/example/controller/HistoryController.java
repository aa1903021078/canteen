package com.example.controller;

import com.example.common.Result;
import com.example.entity.History;
import com.example.service.HistoryService;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 浏览记录前端请求接口
 */
@RestController
@RequestMapping("/history")
public class HistoryController {

    @Resource
    private HistoryService historyService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody History history) {
        historyService.add(history);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result update(@RequestBody History history) {
        historyService.updateById(history);
        return Result.success();
    }

    /**
     * 单个删除
     */
    @DeleteMapping("/delete/{id}")
    public Result delete(@PathVariable Integer id) {
        historyService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result delete(@RequestBody List<Integer> ids) {
        historyService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 单个查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        History history = historyService.selectById(id);
        return Result.success(history);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(History history) {
        List<History> list = historyService.selectAll(history);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(History history,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<History> pageInfo = historyService.selectPage(history, pageNum, pageSize);
        return Result.success(pageInfo);
    }

}
