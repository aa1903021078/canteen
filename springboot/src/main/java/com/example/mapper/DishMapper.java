package com.example.mapper;

import com.example.entity.Dish;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface DishMapper {

    int insert(Dish dish);

    void updateById(Dish dish);

    void deleteById(Integer id);

    @Select("select * from `dish` where id = #{id}")
    Dish selectById(Integer id);

    List<Dish> selectAll(Dish dish);

    @Select("select * from dish where status = '上架' order by sales desc limit 8")
    List<Dish> selectBySalesTop8();
}
