#!/usr/bin/env perl
use Module::Build;
use File::ShareDir;
my $home = $ENV{HOME};

my $build = Module::Build->new(
    module_name   => 'JapaChar',
    license       => 'AGPLv3',
    dist_author   => 'Sergio Iglesias <contact@owlcode.tech>',
    dist_abstract => 'Learn Japanese Characters.',
    create_makefile_pl => 'traditional',
    requires      => {
        'DBI'                         => 0,
        'DBD::SQLite'                 => 0,
        'JSON'                        => 0,
        'Moo'                         => 0,
        'YAML::PP'                    => 0,
        'Path::Tiny'                  => 0,
        'DBIx::Class'                 => 0,
        'Crypt::URandom'              => 0,
        'Mojolicious'                 => 0,
        'Text::CSV'                   => 0,
        'AlgaGTK'                     => 0,
    },
    test_requires      => {
        'Test::MockModule' => 0,
        'Test::Most'       => 0,
        'Test::MockObject' => 0,
    },
    share_dir => 'share',
);
$build->create_build_script;
