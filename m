Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199743;
	b=Q7sHMyaZDLosLkxbsI94+1YCuyZeZfpX733uXpz9GvO3UhyQSkHuSCWr9aHS9VpxVAg0
	 /ELccOSJ/WlQDI36v8n/1XG+KD6Pi+IVDKQEk6b3DwJqM1JJu2wO7obx8HOBh6bst6HG6
	 AV3tOazINYUPR9TaDblT6g9VNsWBt6JkhYJ/mKavhhZaegjYfJR7crTwLStS1t/zMgf43
	 x5LiYvWylYryYkpbd6ia3fX900rKm2nuhpeq6iQS/BEt1D1cz9V5VYptjtiK+4deqEFZi
	 6jj9jigcKfKq7ThtfriIyXYpj0lBKXQYlMwXHrvLP4x/KJqAJbs8ef9k/z7wBeleHqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199743;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gncPEkMqJDgBtMXGm9Yef4uPl0hief25D+uMBKsback=;
	b=l3Jx0uWRE1GoWOBqrw0t7qR1Pd+RLKajTA/of2UR762kr92JR4dUagD9I1SQUwXpmyPA
	 uQyP55TAxLtIvBm4ss9o87GQwGHeAx4J3WqIvwrC+v6dXLYEAy/ZuXClwaEtXYzjMkfBY
	 utqOlztnhcf8zLCfzX5yDT8yS6NHThpsd9ZbQzRjzFZwVB0B10Mfz7fB/w+k/vl8rBBtb
	 t/vuJwEC3i65z1Ww2c6V13pfBOpx1lgoaN1Uq2IA6jaZMEwiWRjih/cOSiJ/c6KJHHHwJ
	 sa5a8gFen0M5BDE7cBAxdLFrC0ZsAN0RppWgbPtfEqdkbDY7HtL0OYHCFb8+p8BD1nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMxIDqFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C37606A682;
	Fri, 25 Dec 2026 11:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMxIDqFB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199743;
	b=GJLOZGepsqhiPheVkx6Z7aMqscpWYE7leSSpqnZdaPp/MrfFwrzF3jES5Lpw4wDgRUqq
	 fNeGKWyyKlYTwSVwgQ7h2ZWrgZPjwjxZlbLDvwAXgAXeyQnrDDbz87BypktEmrlP2LMsa
	 KCZtICLw/RdT2KPc376SRTG4YP42AaCSJTi22y0brH5tcPp224yJOvLekOC/jHoaToEmx
	 G0QqnPGYPUF19qJHl4CNyjuYKwrWHHHLLACapa9Wl1nozK/MmImNFzZKuN8UXkCG1Ldz9
	 1uRH/Svd+ADo811VWDznFmrNZWfWrawIJjYtLb9DhuuMHxApUtLiLdSAy8a2FeIMKgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199743;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gncPEkMqJDgBtMXGm9Yef4uPl0hief25D+uMBKsback=;
	b=IAWWrU64RLoABbcY0tqP3JN/UKc1KgDVYEbJYZGt24YnCcZH9jXVjcn9xAyY9eQVjfwE
	 kgQ2aZx9uPyf1ss31xGk+TcROtVkXVd1SV4DvGI21pjeBS2YditrNKyKmqFulJEhXYlw/
	 lTAGwgdeVKLzT9QlgTn241M6uXuuORB1xPq5u769+ydkQ4zASMjLhHlaNQc2+KnW2oRFG
	 uchhmCp9gwAwH4ozhc8ZlvhLfpYnKfezf5vUI6tUpGEH3oUeXJp+6ABfug9/JL+ALZGUi
	 ySXYWrNluzagioRtAl5k63z6PfMcW+n11haqvewYOTuyBXHBcMn+EUBKHpwIKIsdkXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36F6C1F000DC;
	Fri, 25 Dec 2026 11:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199743;
	bh=gncPEkMqJDgBtMXGm9Yef4uPl0hief25D+uMBKsback=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gMxIDqFBPMV2pCsjeCMbE/uLnWZciftTm3XlJ41rfUT0q3+2A92HXo7QJh9HLa20l
	 +8QW2aO6Sexhtsl0JZPuziYSFrRhfZSxjRmNZlJEJtHlkwv8Ur7NGkx73V9eKycbQk
	 PcAOmZ43G5pk7FHj9nhxqr//KX6YLCugmNP8M8gM1OQzz7YEyQev6yZ+faVtIJbauO
	 0s7LniyfNJ2OW9eooH4eQtfRY1KTZsipNXDEMU5Fxi3hYpkYBFaUlKt/Gm8akjVNrC
	 Ip8byAbY85tQYZDEC0AjdLKkdgqGfalLbjeVUcLcREDC7jGcYaEFyWkOcEhJpWEaxY
	 PZuxgkWiz9zkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B31F557949;
	Fri, 25 Dec 2026 11:55:41 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:29 +0100
Subject: [PATCH 03/11] cachefiles: reset the state of an object when it is
 invalidated
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-cachefiles-state-v1-3-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=5044;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=dJBwhmzGaBhYhM9GWOh3SUgFFbfk7sDkLipDj1gCu1o=;
 b=3T35iLHUu3q3OSe41IwjHGOImPMsCGN4+hpkkEMFvXfCs1kI84Ljhtp2nB7jFv5EeU5WDSwcF
 lh8SsXlrXsTBZSaP2Ar6bG9nhs6XJRAHL4MGcBYjYchDngd7MHpwsiN
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

An invalidation gives the object a new, empty backing file, but
object_size, read_limit and CACHEFILES_OBJECT_UNCOLLECTED keep describing
the old one.  Requests that were started before also go on with the old
file, and when they are collected, their data is accounted to the new
file, which doesn't have it.

Reset the state under size_lock when the file is replaced, and ignore
collection, legacy writes and resizing for a file that is no longer that
of the object.

Also don't let cachefiles_create_tmpfile() set content_info.  That claimed
CACHEFILES_CONTENT_ALL for the old file, even if no new one could be
created.  Set it when a new object gets its file.

Tested together with the next patch, see there.

Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/cachefiles/interface.c | 11 +++++++++++
 fs/cachefiles/io.c        | 17 +++++++++++++----
 fs/cachefiles/namei.c     |  2 +-
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 6013047001c2..5e291f845d89 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -227,6 +227,12 @@ static void cachefiles_resize_cookie(struct netfs_cache_resources *cres,
 	nofs_flags = memalloc_nofs_save();
 	mutex_lock(&object->size_lock);
 
+	/* The file was replaced by an invalidation: it has no old data. */
+	if (file != READ_ONCE(object->file)) {
+		cookie->object_size = new_size;
+		goto out_unlock;
+	}
+
 	i_size = i_size_read(file_inode(file));
 
 	/* If the file shrank, we need to downsize the backing file and clear
@@ -362,15 +368,20 @@ static bool cachefiles_invalidate_cookie(struct fscache_cookie *cookie)
 
 	/* Substitute the VFS target */
 	_debug("sub");
+	mutex_lock(&object->size_lock);
 	spin_lock(&object->lock);
 
 	old_file = object->file;
 	object->file = new_file;
+	object->object_size = 0;
+	atomic64_set(&object->read_limit, 0);
 	object->content_info = CACHEFILES_CONTENT_NO_DATA;
+	clear_bit(CACHEFILES_OBJECT_UNCOLLECTED, &object->flags);
 	set_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags);
 	set_bit(FSCACHE_COOKIE_NEEDS_UPDATE, &object->cookie->flags);
 
 	spin_unlock(&object->lock);
+	mutex_unlock(&object->size_lock);
 	_debug("subbed");
 
 	/* Allow I/O to take place again */
diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
index 6e3aae6645cc..a8c93d59ece2 100644
--- a/fs/cachefiles/io.c
+++ b/fs/cachefiles/io.c
@@ -503,12 +503,16 @@ int __cachefiles_prepare_write(struct cachefiles_object *object,
  * after the EOF.
  */
 static void cachefiles_note_uncollected_write(struct cachefiles_object *object,
+					      struct file *file,
 					      uoff_t end, uoff_t i_size)
 {
 	mutex_lock(&object->size_lock);
-	set_bit(CACHEFILES_OBJECT_UNCOLLECTED, &object->flags);
-	object->content_info = CACHEFILES_CONTENT_BACKFS_MAP;
-	object->object_size = umax(object->object_size, umin(end, i_size));
+	/* Nothing to note if an invalidation has replaced the file. */
+	if (file == READ_ONCE(object->file)) {
+		set_bit(CACHEFILES_OBJECT_UNCOLLECTED, &object->flags);
+		object->content_info = CACHEFILES_CONTENT_BACKFS_MAP;
+		object->object_size = umax(object->object_size, umin(end, i_size));
+	}
 	mutex_unlock(&object->size_lock);
 }
 
@@ -537,7 +541,8 @@ static int cachefiles_prepare_write(struct netfs_cache_resources *cres,
 					 no_space_allocated_yet);
 	cachefiles_end_secure(cache, saved_cred);
 	if (ret == 0)
-		cachefiles_note_uncollected_write(object, *_start + *_len, i_size);
+		cachefiles_note_uncollected_write(object, cachefiles_cres_file(cres),
+						  *_start + *_len, i_size);
 	return ret;
 }
 
@@ -690,6 +695,10 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 	nofs_flags = memalloc_nofs_save();
 	mutex_lock(&object->size_lock);
 
+	/* What went to a file that was replaced by an invalidation is lost. */
+	if (file != READ_ONCE(object->file))
+		goto out_unlock;
+
 	data_to = object->object_size;
 	uncollected = test_bit(CACHEFILES_OBJECT_UNCOLLECTED, &object->flags);
 	inode = file_inode(file);
diff --git a/fs/cachefiles/namei.c b/fs/cachefiles/namei.c
index 9acb97692056..be63db390811 100644
--- a/fs/cachefiles/namei.c
+++ b/fs/cachefiles/namei.c
@@ -473,7 +473,6 @@ struct file *cachefiles_create_tmpfile(struct cachefiles_object *object)
 		goto err_unuse;
 out:
 	cachefiles_end_secure(cache, saved_cred);
-	object->content_info = CACHEFILES_CONTENT_ALL;
 	return file;
 
 err_unuse:
@@ -507,6 +506,7 @@ static bool cachefiles_create_file(struct cachefiles_object *object)
 	set_bit(FSCACHE_COOKIE_NEEDS_UPDATE, &object->cookie->flags);
 	set_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags);
 	_debug("create -> %pD{ino=%llu}", file, file_inode(file)->i_ino);
+	object->content_info = CACHEFILES_CONTENT_ALL;
 	object->file = file;
 	return true;
 }

-- 
2.53.0


