package com.example.controller;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DateTime;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import com.example.common.Result;
import com.example.entity.*;
import com.example.service.*;
import jakarta.annotation.Resource;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/statistics")
public class StatisticsController {

    @Resource
    private DishService dishService;
    @Resource
    private OrdersService ordersService;
    @Resource
    private InformationService informationService;
    @Resource
    private CategoryService categoryService;
    @Resource
    private DishItemService dishItemService;

    @GetMapping("/base")
    public Result base() {
        List<Orders> orders = ordersService.selectAll(new Orders())
                .stream()
                .filter(x -> !"待支付".equals(x.getStatus()))
                .collect(Collectors.toList());

        Map<String, Object> map = new HashMap<>();
        map.put("dishNum", dishService.selectAll(new Dish()).size());
        map.put("orderNum", orders.size());
        map.put("orderTotal", orders.stream().mapToDouble(Orders::getPrice).sum());
        map.put("infoNum", informationService.selectAll(new Information()).size());
        return Result.success(map);
    }

    @GetMapping("/line")
    public Result line() {
        // 获取最近7天的日期数据（年-月-日）放在xList里
        Date today = new Date();
        DateTime start = DateUtil.offsetDay(today, -7);
        List<String> xList = DateUtil.rangeToList(start, today, DateField.DAY_OF_YEAR).stream().map(DateUtil::formatDate).toList();
        List<Double> yList = new ArrayList<>();

        List<Orders> orders = ordersService.selectAll(new Orders()).stream().filter(x -> !"待支付".equals(x.getStatus())).collect(Collectors.toList());
        for (String day : xList) {
            double sum = orders.stream().filter(x -> x.getCreateTime().contains(day)).mapToDouble(Orders::getPrice).sum();
            yList.add(sum);
        }

        Map<String, Object> map = new HashMap<>();
        map.put("xList", xList);
        map.put("yList", yList);
        return Result.success(map);
    }

    @GetMapping("/pie1")
    public Result pie1() {
        List<Map<String, Object>> list = new ArrayList<>();
        List<Category> categories = categoryService.selectAll(new Category());
        List<Dish> dishes = dishService.selectAll(new Dish());
        for (Category category : categories) {
            Map<String, Object> map = new HashMap<>();
            map.put("name", category.getTitle());
            map.put("value", dishes.stream().filter(x -> x.getCategoryId().equals(category.getId())).count());
            list.add(map);
        }
        return Result.success(list);
    }

    @GetMapping("/pie2")
    public Result pie2() {
        List<Map<String, Object>> list = new ArrayList<>();
        List<DishItem> dishItems = dishItemService.selectAll(new DishItem());
        Map<Integer, Long> collect = dishItems.stream().collect(Collectors.groupingBy(DishItem::getDishId, Collectors.counting()));
//        Map<Integer, Integer> collect = dishItems.stream()
//                .collect(Collectors.groupingBy(DishItem::getDishId, Collectors.reducing(0, DishItem::getNum, Integer::sum)));
        for (Integer dishId : collect.keySet()) {
            Map<String, Object> map = new HashMap<>();
            Dish dish = dishService.selectById(dishId);
            if (ObjectUtil.isNotNull(dish)) {
                map.put("name", dish.getName());
                map.put("value", collect.get(dishId));
                list.add(map);
            }
        }
        return Result.success(list);
    }
}
