package com.example.mapper;

import com.example.entity.History;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface HistoryMapper {

    int insert(History history);

    void updateById(History history);

    void deleteById(Integer id);

    @Select("select * from `history` where id = #{id}")
    History selectById(Integer id);

    List<History> selectAll(History history);

    @Delete("delect from history where dish_id = #{dishId}")
    void deleteByDishId(Integer dishId);
}
