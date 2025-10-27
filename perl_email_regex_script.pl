#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста для поиска
my $text = "Контактные данные: john.doe\@example.com, jane.smith\@test.org и admin\@website.net";

# Поиск email-адресов в тексте
my @emails = $text =~ /$email_regex/g;

print "Найденные email-адреса:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Функция для поиска email в строке или файле
sub find_emails {
    my ($input) = @_;
    my @found_emails = $input =~ /$email_regex/g;
    return @found_emails;
}