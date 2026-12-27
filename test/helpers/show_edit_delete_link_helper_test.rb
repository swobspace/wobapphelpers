require 'test_helper'
require 'uri'

class ShowEditDeleteLinkHelperTest < ActionView::TestCase
  include Wobapphelpers::Helpers::All

  setup do
    @post = Post.create(subject: 'bla', body: 'text')
  end

  test "new_link with options :class, :title and :remote" do
    render plain: new_link(Post, class: 'btn btn-small', 
                            title: 'Test title', remote: true)

    assert_select 'a[class=?][title=?][data-remote=?]', 
                  "btn btn-small", "Test title", "true"
  end

  test "show_link with options :class, :title and :remote" do
    render plain: show_link(@post, class: 'btn btn-small', 
                            title: 'Test title', remote: true)

    assert_select 'a[class=?][title=?][data-remote=?]', 
                  "btn btn-small", "Test title", "true"
  end

  test "edit_link with options :class, :title and :remote" do
    render plain: edit_link(@post, class: 'btn btn-small', 
                            title: 'Test title', remote: true)

    assert_select 'a[class=?][title=?][data-remote=?]', 
                  "btn btn-small", "Test title", "true"
  end

  test "delete_link with options :class, :title and :remote" do
    render plain: delete_link(@post, class: 'btn btn-small', 
                            title: 'Test title', remote: true)

    assert_select 'a[class=?][title=?][data-remote=?][data-turbo-method=?]', 
                  "btn btn-small", "Test title", "true", "delete"
  end

  {
    new_link: -> { [Post, new_post_path] },
    show_link: -> { [@post, post_path(@post)] },
    edit_link: -> { [@post, edit_post_path(@post)] },
    delete_link: -> { [@post, post_path(@post)] },
  }.each do |helper, target_and_path|
    test "#{helper} puts params in the URL and preserves HTML options" do
      target, path = instance_exec(&target_and_path)
      original = {
        'params' => { date: '2017-01-01', search: 'a & b+=?' },
        'class' => 'btn btn-small',
        'title' => 'Custom title',
      }
      options = original.deep_dup

      render plain: public_send(helper, target, options)

      assert_select 'a.btn.btn-small[title="Custom title"]', count: 1 do |links|
        link = links.first
        assert_nil link['params']
        uri = URI.parse(link['href'])
        assert_equal path, uri.path
        assert_equal({ 'date' => '2017-01-01', 'search' => 'a & b+=?' },
                     URI.decode_www_form(uri.query).to_h)
        assert_equal 'delete', link['data-turbo-method'] if helper == :delete_link
      end
      assert_equal original, options
    end
  end

  test "delete_link keeps caller's data options unchanged" do
    data = { turbo_method: :delete, source: 'list' }.freeze
    render plain: delete_link(@post, params: {date: '2017-01-01'}, data: data)
    assert_select 'a[data-turbo-method="delete"][data-source="list"][data-turbo-confirm]'
  end

end
