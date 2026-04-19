package com.example.mapper;

import com.example.entity.DishItem;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface DishItemMapper {

    int insert(DishItem dishItem);

    void updateById(DishItem dishItem);

    void deleteById(Integer id);

    @Select("select * from `dish_item` where id = #{id}")
    DishItem selectById(Integer id);

    List<DishItem> selectAll(DishItem dishItem);

}
