package com.example.controller;

import com.example.common.Result;
import com.example.entity.DishItem;
import com.example.service.DishItemService;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 前学生点单端请求接口
 */
@RestController
@RequestMapping("/dishItem")
public class DishItemController {

    @Resource
    private DishItemService dishItemService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody DishItem dishItem) {
        dishItemService.add(dishItem);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result update(@RequestBody DishItem dishItem) {
        dishItemService.updateById(dishItem);
        return Result.success();
    }

    /**
     * 单个删除
     */
    @DeleteMapping("/delete/{id}")
    public Result delete(@PathVariable Integer id) {
        dishItemService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result delete(@RequestBody List<Integer> ids) {
        dishItemService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 单个查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        DishItem dishItem = dishItemService.selectById(id);
        return Result.success(dishItem);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(DishItem dishItem) {
        List<DishItem> list = dishItemService.selectAll(dishItem);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(DishItem dishItem,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<DishItem> pageInfo = dishItemService.selectPage(dishItem, pageNum, pageSize);
        return Result.success(pageInfo);
    }

}
