package com.example.controller;

import com.example.common.Result;
import com.example.entity.Dish;
import com.example.service.DishService;
import com.github.pagehelper.PageInfo;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 菜品信息前端请求接口
 */
@RestController
@RequestMapping("/dish")
public class DishController {

    @Resource
    private DishService dishService;

    /**
     * 新增
     */
    @PostMapping("/add")
    public Result add(@RequestBody Dish dish) {
        dishService.add(dish);
        return Result.success();
    }

    /**
     * 修改
     */
    @PutMapping("/update")
    public Result update(@RequestBody Dish dish) {
        dishService.updateById(dish);
        return Result.success();
    }

    /**
     * 单个删除
     */
    @DeleteMapping("/delete/{id}")
    public Result delete(@PathVariable Integer id) {
        dishService.deleteById(id);
        return Result.success();
    }

    /**
     * 批量删除
     */
    @DeleteMapping("/delete/batch")
    public Result delete(@RequestBody List<Integer> ids) {
        dishService.deleteBatch(ids);
        return Result.success();
    }

    /**
     * 单个查询
     */
    @GetMapping("/selectById/{id}")
    public Result selectById(@PathVariable Integer id) {
        Dish dish = dishService.selectById(id);
        return Result.success(dish);
    }

    /**
     * 查询所有
     */
    @GetMapping("/selectAll")
    public Result selectAll(Dish dish) {
        List<Dish> list = dishService.selectAll(dish);
        return Result.success(list);
    }

    /**
     * 分页查询
     */
    @GetMapping("/selectPage")
    public Result selectPage(Dish dish,
                             @RequestParam(defaultValue = "1") Integer pageNum,
                             @RequestParam(defaultValue = "10") Integer pageSize) {
        PageInfo<Dish> pageInfo = dishService.selectPage(dish, pageNum, pageSize);
        return Result.success(pageInfo);
    }

    /**
     * 查询效率Top8
     */
    @GetMapping("/selectBySalesTop8")
    public Result selectBySalesTop8() {
        List<Dish> list = dishService.selectBySalesTop8();
        return Result.success(list);
    }

}
