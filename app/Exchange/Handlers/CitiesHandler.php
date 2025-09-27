<?php

namespace App\Exchange\Handlers;


use App\Cache\CacheStrategy;
use App\Exchange\Handlers\Abstracts\Handler;
use App\Models\Prices;
use Arr;

class CitiesHandler extends Handler
{
    protected function parseCurrentItem()
    {
        $item = $this->getItem();

        $cityId = $item->getInt('IDcity');
        if (!$cityId || $cityId < 1) {
            return;
        }
        $this->setParsedData('cities', [
            'id' => $cityId,
            'name' => $item->getString('city'),
            'region_id' => $item->getInt('IDregion'),
            'subdomain' => $item->getString('subdomen'),
            'utm_campaign' => $item->getString('utm_campaign'),
            'order_prefix' => $item->getString('prefixZakaz'),
        ]);

        $this->setParsedData('regions', [
            'id' => $item->getInt('IDregion'),
            'name' => $item->getString('region'),
        ]);
    }

    protected function processFile()
    {
        $this->parseData('city1');
    }
}
