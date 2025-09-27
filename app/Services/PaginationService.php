<?php

namespace App\Services;

/**
 * @OA\Schema(
 *     schema="Pagination",
 *     title="Пагинация",
 *     @OA\Property(
 *          description="Ссылки на страницы",
 *          property="links",
 *          type="array",
 *          @OA\Items(
 *              @OA\Property(
 *                   description="Первая страница",
 *                   property="first",
 *                   type="string",
 *                   example="https://dls.ru/api/tasks/events?page=1"
 *              ),
 *              @OA\Property(
 *                   description="Последняя страница",
 *                   property="last",
 *                   type="string",
 *                   example="https://dls.ru/api/tasks/events?page=5"
 *              ),
 *              @OA\Property(
 *                   description="Предыдущая страница",
 *                   property="prev",
 *                   type="string",
 *                   example="https://dls.ru/api/tasks/events?page=2"
 *              ),
 *              @OA\Property(
 *                   description="Следующая страница",
 *                   property="next",
 *                   type="string",
 *                   example="https://dls.ru/api/tasks/events?page=4"
 *              ),
 *          )
 *     ),
 *     @OA\Property(
 *          description="Мета информация",
 *          property="meta",
 *          type="array",
 *          @OA\Items(
 *              @OA\Property(
 *                   description="Текущая страница",
 *                   property="current_page",
 *                   type="integer",
 *                   example="3"
 *              ),
 *              @OA\Property(
 *                   description="Номер первого объекта",
 *                   property="from",
 *                   type="integer",
 *                   example="201"
 *              ),
 *              @OA\Property(
 *                   description="Последняя страница",
 *                   property="last_page",
 *                   type="integer",
 *                   example="5"
 *              ),
 *              @OA\Property(
 *                   description="Бесполезные данные, как то скрыть",
 *                   property="links",
 *                   type="array",
 *                   @OA\Items(type="array",@OA\Items(type="string"))
 *              ),
 *              @OA\Property(
 *                   description="Адрес страницы",
 *                   property="path",
 *                   type="string",
 *                   example="https://dls.ru/api/tasks/events"
 *              ),
 *              @OA\Property(
 *                   description="Количество объектов на странице",
 *                   property="per_page",
 *                   type="integer",
 *                   example="100"
 *              ),
 *              @OA\Property(
 *                   description="Сколько объектов просмотренно",
 *                   property="to",
 *                   type="integer",
 *                   example="300"
 *              ),
 *              @OA\Property(
 *                   description="Всего объектов",
 *                   property="total",
 *                   type="integer",
 *                   example="450"
 *              ),
 *          )
 *     ),
 * )
 */
class PaginationService
{

}
