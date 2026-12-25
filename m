Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199744;
	b=cewFUNd1SNW/bR6EUITUM/77YtnlEnX/r2R+U5nAxkWMQrdTxoIcPQKnzMW2yxLxhIzo
	 y71d/hY2FKeUePlUrqBf/ReFzIaA/u86PTTJ+JqrPz1lt8E9Twwr0EttoHvj6dkznUWLa
	 ca2oA5HUO66c4PWw6xaD4YdU96PMbT0OErubsb9NNuDxFyD6AWG9VWY89RDIUP3NwhaS5
	 NZTiHjvDOWzRX1Tg0WDLjI35E0vfygonf7opy6/+fKWRR1HTxo4XKKgWtB4iCNJdRfcXx
	 vjWZ4lvVZB2/iIDQJAasaO1nepDSHbA3r6jL67zCCPkdZgLg3Vb9O5Vpl3utRmCKpEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199744;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V96vFlFosZ4SML1ZA72VRRVoYoBKvvlIkzC15hQADXw=;
	b=2kYo+pjjK6NQMAKjMh1Zpts/Dwr8yiMrwaKOXpBV5w4AxfrtHCaAlQVwbq3gJHPbHAgq
	 9o8VO3ExCJUa2EBGVNFCRuq8mX01XJ3o41NEzoq73JnVeZM8fmnCn2LZYyzZLWMsqFgsL
	 S+cTPQgmdtktP19uz87Q1W/X/uDjf7VMVPwZqmc0d8Cart+iczhZobJ73isI8xWHT358z
	 x2vRCGdVdH5KlpbhzEKt/JUOy2MC6bHaRGIo5H8nwaKV880M57LKVeSF7e2G8HYauM6QV
	 /XwIT/weIklvLnT+yN5dnI2XbGw3cQkdJsfuIbU6hP4mW0XLwQiPEcHfd+2S5YAmofg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksfOZYMP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59939606A6A6;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksfOZYMP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199744;
	b=ZOabUEe5byyN4ybzb7nKFICywL4KjNU2KHT9uwh/7mvY/bK0qj2QETR3iu1leXX9GlsJ
	 BvAEwV56q99K6iFdRcVXb70GXhq6gwc1e3+IEt3SubfI8vHmjoKRgfSNyCj2kkTxArQt8
	 oeNw/vqtJSqN1QC12jnQt15VCtN1FBJ5NxnTyY0tnFFt/HrH8Ddkq5CQv7lBS5/6XhkJO
	 EL3nzlfVNChBVknlT6GheqarwXpltx3DVBLiwdxKHLRnMzQdBFQ00yBqki2AqtHQll35W
	 J3vuWMuPtPXoSvtZDI97BgqkAghcXgEm0jZ9a/gftjGpBteeE+X2Kl4QCmIhMzkHw5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V96vFlFosZ4SML1ZA72VRRVoYoBKvvlIkzC15hQADXw=;
	b=yCFMExcDyNlEpIuKNDTCP/wsS9F3KfthA4rG069oSYQAMXEaAe5ELZTuWGnERwX2FdXk
	 sCDkv+95yqX+OJRmbTMf3mRHAc6yn/+5CisH9wRlbzMau/MGfMGqLVMwehc2HJ6xk2odK
	 DFAmsVdz64l7qNk/OlwdSuqOA+wZENDi5xaP95UdY+cnxF29eQy41UZmZcWDZF2T9wyAo
	 5/ozb45rEFzWHEzRhTGVS082RYkEV0ZbhE8eXdrqwdWLYMu9GtiRCL4hbj7UqP3Bo/DPJ
	 QoKkQ+VI0E/Iay5J+mPWwiLMOMwANLQxnBOHed4e41YAcISsJSVU7GMSAUedwyevtWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7600A1F000DD;
	Fri, 25 Dec 2026 11:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199744;
	bh=V96vFlFosZ4SML1ZA72VRRVoYoBKvvlIkzC15hQADXw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ksfOZYMP9IStOz5vAYvBc54zuuCyjeVDQwj3aW5/RSforv7AphPIgL46YO6SUPyv4
	 h0DholD39RYDobVBWO59wRsvIPYo4mi7zDC20dxcyGeCQJ1XdLcd6aTrbw8Wn8a8e4
	 RpmWJ/mGv7xEXD5rGU1JMeQ7y4Y0RGAfRimoqMQH7oJ3sLNZfB67iCet/YToLxnuQH
	 +0OZVQ6guqjN7STRYZPPobERKHL8aUwiP1f1c8pAR7gLxg4YopO4jXTOLSUavMEBKy
	 mVW4VNcNnDcX5l/7BS4CeaHmX/bXGyLYlu7JfmCh8XYGA8Wbcz6NVPvlFEZ/W+OWH2
	 zlvAiy0yt7AmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F35F25794D;
	Fri, 25 Dec 2026 11:55:41 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:30 +0100
Subject: [PATCH 04/11] cachefiles: fix the accounting of parallel copies of
 read data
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
Message-Id: <20261225-cachefiles-state-v1-4-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=4219;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Q0Qz2Qfiz5PMb5sbsGfFddWfEymbWgpIQs1yRBfu1VM=;
 b=m+datDb7vTKRVLMISephxryg6FBce0HRvIaO9rxYMru7aeU086zpREiB6Vf89tm258IoXVw2/
 h/QDJcuVTfwAOG4Ga8ngAriE5nMPBAXDPnDzc8Zgr/n2qji8u1Ge4J5
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

Requests that copy read data to the cache (NETFS_PGPRIV2_COPY_TO_CACHE,
used by ceph and nfs) aren't serialised by NETFS_ICTX_WB_LOCK.  Each works
with the size that the backing file had when it was started, so with two of
them for an empty file, both find it empty:

  - A copies 1M-1M+64k, B copies 0-64k, both see a size of 0
  - A is collected: CACHEFILES_CONTENT_BACKFS_MAP
  - B is collected, starts at 0: CACHEFILES_CONTENT_ALL
  - C copies 64k-128k, sees a size of 1M+64k and sets read_limit to it

Now everything up to 1M+64k is taken for cached, and reading at 512k
returns zeros.

The size may also be out of date because the file was truncated, and then
read_limit is raised beyond the EOF again.

For these requests, go by what was collected so far, which is read_limit,
under size_lock.  Leave out what is beyond the end of the backing file by
now, and don't lower object_size.

Tested with ceph on a KASAN and lockdep kernel, cache on ext4.  The first
test is the above.  The second does parallel reads, each followed by
punching a hole, truncating or writing:

                                      before          with the series
  parallel reads, files with zeros    3 of 8          0 of 16
  reads against truncate etc.,
    reads returning wrong data        2               0
    files without any                 31              40

In an earlier run of the second test, on ceph-client/testing and with
collection delayed by 30 ms, collection hit a replaced file 1300 times and
a shortened one 486 times.  All reads were right with the series.

Fixes: c990057233d1 ("cachefiles: Don't rely on backing fs storage map for most use cases")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/cachefiles/io.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
index a8c93d59ece2..c20846da39f7 100644
--- a/fs/cachefiles/io.c
+++ b/fs/cachefiles/io.c
@@ -662,7 +662,8 @@ static void cachefiles_issue_write(struct netfs_io_subrequest *subreq)
  * and, furthermore, is rounded up to the nearest DIO block boundary.
  *
  * Concurrent updates should be protected against by the caller.  Netfslib
- * holds NETFS_ICTX_WB_LOCK as a lock on writeback requests.  DIO writes
+ * holds NETFS_ICTX_WB_LOCK as a lock on writeback requests, but not on requests
+ * that copy data that was read (NETFS_PGPRIV2_COPY_TO_CACHE).  DIO writes
  * invalidate the cookie and caching is kept disabled until all users have
  * unused the cookie.  Writes by fscache_write_to_cache() aren't covered by
  * that; object->size_lock serialises us with those and with resizing.
@@ -683,6 +684,7 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 	bool uncollected;
 	uoff_t end = start + len;
 	uoff_t pad_end;
+	bool copy = wreq->origin == NETFS_PGPRIV2_COPY_TO_CACHE;
 	unsigned int nofs_flags;
 	int ret;
 
@@ -726,6 +728,18 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 		len = 0;
 	}
 
+	/* Copies of data that was read may run in parallel with each other and
+	 * with a truncation.  The size of the backing file when this one was
+	 * started may be out of date or include data of others that isn't
+	 * collected yet, so go by what was collected so far, and leave out what
+	 * was cut off in the meantime.
+	 */
+	if (copy) {
+		old_size = atomic64_read(&object->read_limit);
+		end = umin(end, new_size);
+		start = umin(start, end);
+	}
+
 	/* Zeroth case: Single monolithic files are handled specially.
 	 */
 	if (wreq->origin == NETFS_WRITEBACK_SINGLE) {
@@ -850,8 +864,10 @@ static void cachefiles_collect_write(struct netfs_io_request *wreq,
 	 */
 	object->object_size = umin(read_limit, wreq->i_size);
 
-	/* wreq->i_size and old_size may predate an uncollected write. */
-	if (uncollected)
+	/* wreq->i_size and old_size may predate an uncollected write, and
+	 * wreq->i_size that of a copy may predate another copy.
+	 */
+	if (uncollected || copy)
 		object->object_size = umax(object->object_size, data_to);
 
 	/* Raise the limit at which reads can access the file. */

-- 
2.53.0


