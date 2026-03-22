function addPost() {
  const input = document.getElementById('postInput');
  const text = input.value.trim();
  if(!text) return;
  const postsDiv = document.getElementById('posts');
  const post = document.createElement('div');
  post.className='post';
  post.textContent=text;
  postsDiv.prepend(post);
  input.value='';
}