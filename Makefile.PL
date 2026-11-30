use 5.006;
use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME                => 'Test::Mojo::Plack',
    AUTHOR              => q{Nicolas Mendoza <mendoza@pvv.ntnu.no>},
    VERSION_FROM        => 'lib/Test/Mojo/Plack.pm',
    ABSTRACT_FROM       => 'lib/Test/Mojo/Plack.pm',
    ($ExtUtils::MakeMaker::VERSION >= 6.3002
      ? ('LICENSE'=> 'perl')
      : ()),
    ($ExtUtils::MakeMaker::VERSION >= 6.48
      ? (MIN_PERL_VERSION => '5.010001')   # what Mojolicious 5.0 needs
      : ()),
    PL_FILES            => {},
    PREREQ_PM => {
        'IO::String' => 0,
        'Test::More' => 0,
        'Mojolicious' => 5.0,
        'Class::Load' => 0,
        'List::MoreUtils' => 0,
        'Scalar::Util' => 0,
    },
    ($ExtUtils::MakeMaker::VERSION >= 6.46
      ? (META_MERGE => {
            'meta-spec' => { version => 2 },
            resources   => {
                repository => {
                    type => 'git',
                    url  => 'https://github.com/nicomen/test-mojo-plack.git',
                    web  => 'https://github.com/nicomen/test-mojo-plack',
                },
                bugtracker => { web => 'https://github.com/nicomen/test-mojo-plack/issues' },
            },
        })
      : ()),
    dist                => { COMPRESS => 'gzip -9f', SUFFIX => 'gz', },
    clean               => { FILES => 'Test-Mojo-Plack-*' },
);
