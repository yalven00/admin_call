<?php

namespace App\Exchange\Handlers\Items;


use App\Data\ScheduleData;
use DateTime;
use Illuminate\Support\Arr;
use SimpleXMLElement;

class Item
{
    /**
     * @var SimpleXMLElement
     */
    protected $element;

    public function __construct(SimpleXMLElement $element)
    {
        $this->element = $element;
    }

    public function __get($name)
    {
        return $this->element->{$name};
    }

    public function get($name)
    {
        return new static($this->element->{$name});
    }

    public function toInt(): int
    {
        return (int)preg_replace('/[^0-9]/', '', $this->toString());
    }

    public function getInt($name, $default = null)
    {
        $item = $this->get($name);
        return $item->isEmpty() ? $default : $item->toInt();
    }

    public function toFloat(): float
    {
        return floatval(preg_replace(["/[^\-0-9\.\,]/", "/\,/"], ["", "."], $this->toString()));
    }

    public function getFloat($name, $default = null)
    {
        $item = $this->get($name);
        return $item->isEmpty() ? $default : $item->toFloat();
    }

    public function getDate($name)
    {
        $date = $this->getString($name);
        return !empty($date) ? new DateTime($date) : null;
    }

    public function getString($name, $default = null)
    {
        $item = $this->get($name);
        return $item->isEmpty() ? $default : $item->toString();
    }

    public function getChildItem($name)
    {
        return new static($this->{$name});
    }

    public function each($name, $func)
    {
        foreach ($this->{$name} as $el) {
            $func(new static($el));
        }
    }

    public function toString()
    {
        return trim((string)$this->element);
    }

    public function isEmpty()
    {
        return empty($this->toString());
    }

    public function getScheduleData($name) : ScheduleData
    {
        $text = $this->getString($name);
        preg_match('/С (\d{2}:\d{2}) по (\d{2}:\d{2}), Обед с ((\d{2}:\d{2})? по (\d{2}:\d{2})?)?/', $text, $matches);
        $data = new ScheduleData();
        if (sizeof($matches) >= 3) {
            $data->start = $matches[1];
            $data->end = $matches[2];
            if (sizeof($matches) >= 5) {
                $data->dinnerStart = $matches[4];
                $data->dinnerEnd = $matches[5];
            }
        }
        return $data;
    }

    public function getWeekDayNumber($name)
    {
        $dayString = $this->getString($name);
        $dayAliases = [
            ['Понедельник', 'Вторник', 'Среда', 'Четверг', 'Пятница', 'Суббота', 'Воскресенье'],
            ['пн', 'вт', 'ср', 'чт', 'пт', 'сб', 'вс'],
        ];
        foreach ($dayAliases as $days) {
            $dayNumber = array_search($dayString, $days);
            if ($dayNumber !== false) {
                return $dayNumber;
            }
        }
        return 0;
    }

    public function isEmptyFields(array $fields)
    {
        foreach ($fields as $field) {
            if ($this->get($field)->isEmpty()) {
                return true;
            }
        }
        return false;
    }

    public function getAttr($name, $default = null)
    {
        return (string)$this->element->attributes()->{$name};
    }

    public function getWarehouseId()
    {
        return $this->getString('code_Warehouse') . $this->getString('Type_of_Warehouse');
    }
}
