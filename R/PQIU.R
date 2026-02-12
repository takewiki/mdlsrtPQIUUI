#' 产品质量检验单信息上传生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' PQIUUI()
PQIUUI <- function(tabTitle ='产品质量检验单信息上传',
                                 colTitles =c('操作区域','操作区域','显示区域'),
                                 widthRates =c(6,6,12),
                                 func_left = PQIUUI_left,
                                 func_right =PQIUUI_right,
                                 func_bottom = PQIUUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' PQIUUI_left()
PQIUUI_left <- function() {


  res <- tagList(


    tsui::uiTemplate(templateName = '产品质量检验单信息模板'),
    tsui::mdl_file(id ='text_flie_PQIU' ,label ='上传文件' ),
    shiny::actionButton(inputId = 'btn_PQIU_Up',label = '上传产品检验单信息')







  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' PQIUUI_bottom()
PQIUUI_right <- function() {
  res <- tagList(




  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' PQIUUI_bottom()
PQIUUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'PQIU_resultView',label ='结果显示' ))

  )
  return(res)

}
