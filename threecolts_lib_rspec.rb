require 'rspec'
require_relative 'threecolts_lib'

describe ThreecoltsLib do
  let(:lib) { ThreecoltsLib.new }

  describe '#count_unique_urls' do
    context 'when given an array of URLs with duplicates' do
      let(:urls) { ['https://www.example.com', 'https://www.example.com', 'https://www.google.com'] }

      it 'returns the number of unique URLs' do
        expect(lib.count_unique_urls(urls)).to eq(2)
      end
    end

    context 'when given an empty array' do
      let(:urls) { [] }

      it 'returns 0' do
        expect(lib.count_unique_urls(urls)).to eq(0)
      end
    end

    context 'when given an array with invalid URLs' do
      let(:urls) { ['not a valid URL', 'ftp://example.com'] }

      it 'ignores the invalid URLs' do
        expect(lib.count_unique_urls(urls)).to eq(0)
      end
    end
  end

  describe '#count_unique_urls_per_top_level_domain' do
    context 'when given an array of URLs with different top-level domains' do
      let(:urls) { ['https://www.example.com', 'https://blog.example.com', 'https://www.google.com'] }

      it 'returns a hash with the count of unique URLs per top-level domain' do
        expect(lib.count_unique_urls_per_top_level_domain(urls)).to eq({
          'example.com' => 2,
          'google.com' => 1
        })
      end
    end

    context 'when given an empty array' do
      let(:urls) { [] }

      it 'returns an empty hash' do
        expect(lib.count_unique_urls_per_top_level_domain(urls)).to eq({})
      end
    end

    context 'when given an array with invalid URLs' do
      let(:urls) { ['not a valid URL', 'ftp://example.com'] }

      it 'ignores the invalid URLs' do
        expect(lib.count_unique_urls_per_top_level_domain(urls)).to eq({})
      end
    end
  end

  describe '#normalize_url' do
    context 'when given a valid URL' do
      let(:url) { 'https://www.example.com/path?query=value#fragment' }

      it 'removes the query parameters and fragment identifier' do
        expect(lib.send(:normalize_url, url)).to eq('https://www.example.com/path')
      end

      it 'removes the trailing slash (except for the root path)' do
        expect(lib.send(:normalize_url, 'https://www.example.com/path/')).to eq('https://www.example.com/path')
      end

      it 'removes authentication info and port number' do
        expect(lib.send(:normalize_url, 'https://user:pass@example.com:8080/path')).to eq('https://example.com/path')
      end
    end

    context 'when given an invalid URL' do
      let(:url) { 'not a valid URL' }

      it 'returns nil' do
        expect(lib.send(:normalize_url, url)).to be_nil
      end
    end
  end
end
