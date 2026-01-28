require_relative 'lib/exa/version'

Gem::Specification.new do | spec |

  spec.name             = 'exa-rb'
  spec.version          = Exa::VERSION
  spec.authors          = [ 'Kristoph Cichocki-Romanov' ]
  spec.email            = [ 'rubygems.org@kristoph.net' ]

  spec.summary          =
    "The Exa gem implements a lightweight interface to the Exa.ai API for neural " \
    "and keyword-based web search with content retrieval capabilities."
  spec.description      =
    "The Exa gem implements a lightweight interface to the Exa.ai API. Exa provides " \
    "powerful neural search capabilities that go beyond traditional keyword matching " \
    "to understand semantic meaning and context.\n" \
    "\n" \
    "This gem supports search, find similar, answer, and contents endpoints. It " \
    "includes both a Ruby API and a command-line interface (exa) for quick searches " \
    "from the terminal."
  spec.license          = 'MIT'
  spec.homepage         = 'https://github.com/EndlessInternational/exa-rb'
  spec.metadata         = {
    'source_code_uri'   => 'https://github.com/EndlessInternational/exa-rb',
    'bug_tracker_uri'   => 'https://github.com/EndlessInternational/exa-rb/issues',
  }

  spec.required_ruby_version = '>= 3.0'
  spec.files            = Dir[ "lib/**/*.rb", "bin/exa", "LICENSE", "README.md", "exa-rb.gemspec" ]
  spec.bindir           = 'bin'
  spec.executables      = [ 'exa' ]
  spec.require_paths    = [ "lib" ]

  spec.add_runtime_dependency 'faraday', '~> 2'
  spec.add_runtime_dependency 'dynamicschema', '~> 2'

  spec.add_development_dependency 'minitest', '~> 5.25'
  spec.add_development_dependency 'debug', '~> 1.9'
  spec.add_development_dependency 'vcr', '~> 6.3'

end
