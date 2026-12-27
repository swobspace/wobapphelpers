require 'test_helper'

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




  test "new_link passes params to the path" do
    render plain: new_link(Post, params: {date: '2017-01-01'})

    assert_select 'a[href=?]', '/posts/new?date=2017-01-01'
    assert_select 'a[params]', 0
  end

  test "show_link passes params to the path" do
    render plain: show_link(@post, params: {date: '2017-01-01'})

    assert_select 'a[href=?]', "/posts/#{@post.id}?date=2017-01-01"
    assert_select 'a[params]', 0
  end

  test "edit_link passes params to the path" do
    render plain: edit_link(@post, params: {date: '2017-01-01'})

    assert_select 'a[href=?]', "/posts/#{@post.id}/edit?date=2017-01-01"
    assert_select 'a[params]', 0
  end

  test "delete_link passes params to the path" do
    render plain: delete_link(@post, params: {date: '2017-01-01'})

    assert_select 'a[href=?]', "/posts/#{@post.id}?date=2017-01-01"
    assert_select 'a[params]', 0
  end

  test "delete_button passes params to the path" do
    render plain: delete_button(@post, params: {date: '2017-01-01'})

    assert_select 'form[action=?]', "/posts/#{@post.id}?date=2017-01-01"
  end

end
