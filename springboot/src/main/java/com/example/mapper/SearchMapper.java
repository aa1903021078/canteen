package com.example.mapper;

import com.example.entity.Search;
import org.apache.ibatis.annotations.Select;

import java.util.List;

public interface SearchMapper {

    int insert(Search search);

    void deleteById(Integer id);

    @Select("select * from `search` where id = #{id}")
    Search selectById(Integer id);

    List<Search> selectAll(Search search);

}
