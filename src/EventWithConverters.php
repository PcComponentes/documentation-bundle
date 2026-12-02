<?php
declare(strict_types=1);

namespace PcComponentes\DocumentationBundle;

final class EventWithConverters implements \JsonSerializable
{
    private array $converters = [];

    private function __construct(private string $name, private string $className)
    {
    }

    public static function from(string $name, string $className): self
    {
        return new self($name, $className);
    }

    public function addConverter(string $converter): void
    {
        if (true === \in_array($converter, $this->converters, true)) {
            return;
        }

        $this->converters[] = $converter;
    }

    public function name(): string
    {
        return $this->name;
    }

    public function className(): string
    {
        return $this->className;
    }

    public function converters(): array
    {
        return $this->converters;
    }

    public function jsonSerialize(): array
    {
        return [
            'name' => $this->name,
            'className' => $this->className,
            'converters' => $this->converters,
        ];
    }
}
