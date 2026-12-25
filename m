Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174500;
	b=dG7NByylZIBY9HZzsa9XbsZQ4+7zmQp1O1Vf+mDx+UCKOI3CQXGUobTFd3B2OhuLprdf
	 zZRTq52yCB70lD8thD0wSSSz9fJyEzndjJwEC+MXp1vK3+XsviZIQvRckY7ZcnFYmzALq
	 d0AQzQgFU6Mdw5vt6aZRhd+aUH634+9boER71MwYKiK00WaSqh+bgQZ87CSd88EALWwzV
	 +gzzK7f9V9OCKOucWB3sJkcouDoboho/ZTS2mgkq7Ruit4jj53CYTsfE+GADCvpbV054C
	 yIZ+XH8qM8r/nxA8eUjUSzyCZP0vQPFRCIfEiUXZuA8BkXk/3QRzk26iCYmq8tnT9ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174500;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aWbBFWc8yt50x2q5+lhDovqWsKVCkjHBnrFC5MkjjYE=;
	b=FCrEGDxja2q4SrSTZ2ptHRW4ojC2s9FoRDlYOQngV0wfJ4lPZ+uZyL5wVZ8AaiSXF47w
	 EmdZXyxsJobrJSf8CZSWn4iSYxToS09uoO6xABJXUA3VodZaAirBznvfS5WINJ3omkFep
	 b3z6D/DAEwouCjUo+1chY7jU+CXcqboIe5FjJ7gPw66nhukkMnbbBmbjMPDaHOXm1dHy6
	 oIVaPCB7lOvmT4GvlVqQDLJnTZulAtpXB3QTfDo1NxaiaEwqDRmWOIrjymna/ffBQ1V21
	 9AHOn5+EdoS2PQvnK0EQC+pD8IIRCp5VtR52WNzL4PjyxmKxt5NKOpD+kBfDHNvbRGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1+Hf2+z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454AA606A684;
	Fri, 25 Dec 2026 04:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1+Hf2+z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798174500;
	b=DW7zgd2hlZiGUI8p95I/lfN3HY6+B4AvNfuYgiXyc4L3ajlS4+m7qEQeVyTdMichgkwA
	 8o0wFcyC2zn0ZM7JVM4VZ0Zd3s5phmWMXu3DhpFoDoCEe5ZDg2+kps8csckyoGwkhsKfw
	 wyc5NHvesZm3i4CJxnDzYka5wku5+edskT9mqcmyhVrr6MGOi7/3jpg759RmnKubhBrPu
	 bvlMTSy+xz8eMLk5WTkny5qo8SU40ET6pZvXw6EMt/VkKur7bhjj3QLtQkKKk5cCSjrEx
	 pFjiiXYB0BiqSMZg7v6jk3zsjKMlo/3SuXwPdQZdlg76+pq2P3XlMTQkPFziFgNneGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798174500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aWbBFWc8yt50x2q5+lhDovqWsKVCkjHBnrFC5MkjjYE=;
	b=KOhe2uoVKS+cZKR1x3+ZzFvoy+tOI6aASvBPIXx2VESf30vvCTspyVyCSv55CzGzp4Yf
	 HxvenN+cpSaL+/E/yHFw0USwPiBLqpyrOKdRNWE2P/TjCbXkObPksZxYkyQjhdcbuq1QO
	 VNhYrG1lDkyIdr4qZwfMVtiwjfZfBBfDMhNr8RKa7I/CeOfITk1+bJylU9ASOwM0qme2I
	 984x+B+LJROZ6jVmozbHC4x9d/2T2GX8rRGYPaZq5//OhrUiLcmqaODR3wdpBBRv5i10E
	 8MxbBaQXxLD4BZtX0XoBtwKdxVhZ5arRIptSi103gKM4Yn8EtZgwQk3aAQK9bON4YOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 339221F000DE;
	Fri, 25 Dec 2026 04:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798174499;
	bh=aWbBFWc8yt50x2q5+lhDovqWsKVCkjHBnrFC5MkjjYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L1+Hf2+z3hTB+eY5hS0WIvC7wQZd2BZISV5khVTkHfOnaA9zxiKtYqGzvd1PS/3jv
	 Qw6GH/9gdc5C+RJuArZuh5f92n8/JEeQm3kqhd56wGu9fIor+DHO0O5V+1jxEQOnXt
	 2ItZ5He52PbUUPS7btg65Ve5idXqrGCr0RvBjNxDqf3JaeDG4PepaV3f5SJ4VRdpix
	 WeJzbJtGYTPmjHVHhWD035dSUo0I9ammoYRIwtM6dXhF0cso7oPg2DYFyKogYeqSby
	 R2A4RREK1JIrzyXAHPl+gCrnXJXtUb2+DSUCeKUpYl64yKjPBcMuhh72hkuniUmz6J
	 YiB/FUIj5t1FQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFD1C57834;
	Fri, 25 Dec 2026 04:54:58 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 05:54:51 +0100
Subject: [PATCH 2/3] ceph: clear the page after the EOF before writing it
 back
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
Message-Id: <20261225-ceph-eof-page-v1-2-67834e1d1060@clyso.com>
References: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
In-Reply-To: <20261225-ceph-eof-page-v1-0-67834e1d1060@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Max Kellermann <max.kellermann@ionos.com>, 
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798174496; l=3863;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=m8D4+S/uShmrFOBgy1urHPW43Y/viQydBgnQ+gisjOY=;
 b=RheeZMWzvgwJp/AJloK/6E67sUwb4WSHWl+gRavEmCGawaAxXyBpL6SYNYN3nx/uCcPzPfRlt
 G3IzyWWjJ58Ci83ID5jAoPb59Qs7aadYRboSmhMM7zPBZcgLByARYIG
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

An application can store something after the EOF through a shared mapping.
Nobody clears that at writeback, while other filesystems do (for example
block_write_full_folio() and iomap).  It isn't sent to the OSDs, with two
exceptions:

 - fscache gets the whole last page

 - the last block of an encrypted file is encrypted and sent as a whole

When the file has grown later and the page cache was dropped, reading the
page returns what was stored there instead of zeros:

  - map a file of 102943 bytes shared, store to the last byte and to
    the rest of its page, fsync(), drop the page cache
  - ftruncate() to 2M, read the page

cachefiles_collect_write() clears such padding, but only when a write
issued by netfslib jumps over it, which doesn't happen here.

Clear the rest of the page before it is encrypted and written.  The folio
is locked and write-protected at that point.  Use the size that also
limits what is sent to the OSDs: the size of the snapshot when writing
data of one.

cachefiles sometimes hides the problem by clearing what is after the old
EOF, but that also hits data that was written there.  It stops doing that
with "cachefiles: track the size of writes by fscache_write_to_cache()",
which is sent separately and needs this patch.

Files with something else than zeros after the old EOF, on a KASAN and
lockdep kernel:

                                              before     after
  "fsc", ftruncate() up                       16 of 16   0 of 16
  "fsc", snapshot, then ftruncate() up         8 of 8    0 of 8
  encrypted, no "fsc", ftruncate() up          8 of 8    0 of 8
  encrypted, "fsc", ftruncate() up             8 of 8    0 of 8

The snapshot case failed for 3 of 8 files in another run before.

Fixes: 1702e7973410 ("ceph: add fscache writeback support")
Fixes: d55207717ded ("ceph: add encryption support to writepage and writepages")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 6c40a5a870fe..37b1c34d77af 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -1049,6 +1049,25 @@ static u64 get_writepages_data_length(struct inode *inode,
 	return ret;
 }
 
+/*
+ * Clear what follows the EOF in a folio that is about to be written.  A store
+ * through a shared mapping may have left something there.  It must neither get
+ * into fscache, which is given whole pages, nor into the last block of an
+ * encrypted file, or it shows up when the file grows.
+ *
+ * @i_size is the size that limits what is written.  For data of a snapshot that
+ * isn't the size of the inode, which may have been truncated since.
+ *
+ * The folio must be locked, and clean so that nobody can store to it.
+ */
+static void ceph_folio_clear_after_eof(struct folio *folio, loff_t i_size)
+{
+	loff_t pos = folio_pos(folio);
+
+	if (i_size > pos && i_size < pos + folio_size(folio))
+		folio_zero_segment(folio, i_size - pos, folio_size(folio));
+}
+
 /* Write-protect a locked folio, so that the next store to it causes a fault. */
 static void ceph_folio_mkclean(struct folio *folio)
 {
@@ -1232,6 +1251,7 @@ static int write_folio_nounlock(struct folio *folio,
 	if (wlen < len)
 		len = wlen;
 
+	ceph_folio_clear_after_eof(folio, ceph_wbc.i_size);
 	folio_start_writeback(folio);
 	if (caching)
 		ceph_folio_start_fscache(folio);
@@ -1859,6 +1879,11 @@ void ceph_process_folio_batch(struct address_space *mapping,
 			continue;
 		}
 
+		/* before it's encrypted */
+		ceph_folio_clear_after_eof(folio, ceph_wbc->size_stable ?
+					   ceph_wbc->i_size :
+					   i_size_read(inode));
+
 		/*
 		 * We have something to write.  If this is
 		 * the first locked page this time through,

-- 
2.53.0


