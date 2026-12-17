Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797485336;
	b=r/wgssYyELMhJ7oPluePBywOZ7mw0r2vCHg41hLVYV9P1RCC24NbzQLh4hMp4riwH06F
	 1Rz2RwUJyQk2kF/aeCd5w5EKyUo7wqUdBkuFqLHto/OVv/NDn9lUCOGLaH/Hpbn8KQcnp
	 dxeO8yVLiCPUiLc2abj2/NyIWEGB1DeTqezstvGSxrBvlB18IgS8QMTDHiJ5z3pqF0in1
	 gvLwzDgNKG4ILMGHT51LMTMhJFPfdjLKcj9Iu3Na6xTkwXz0vnaAmNWVDO+uKvIsLi8+X
	 HSGEuV+EuKn3acTeZYiUHMysOZQtcL89Ba+iAd/jySQP1vafhIcudBZUYo/IS6GO+9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bwW4RaMz5YWdGoVSgWBTampD84WT96fdR3qdtXU1yfc=;
	b=tcbdFDwbwh9aD4ycwNrv62yrCDLBFmxWzLearjEEzy3nRSawwbqzITG9KLHhBwCKJwcT
	 mGZEURDD4gmvHs+eXKJmlb/42DohgNWNBy6dNVAktiDGxlwErpBRpNPr1VoBcaNoOslOb
	 tuQPGH7cb+tcSwDpMEmFtK6MxVjRPHaxXRBt9JRKdLDocmE+emdRJYbkRhDXCCsjhEoQW
	 Qv8fCJyhep4n5zq8BiFCebIcuj5GLstLvbSKmQgHIu+b5Kzc/14Ir91r31aToFJ1ucR1s
	 aAKxafjfPGjeXfKglxid2bYr3+n+/60Kbiv2OfmU5xEC8AlgtWf9hpAQvheQaYpUNrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmubS08L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B06606A338;
	Thu, 17 Dec 2026 05:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmubS08L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797485336;
	b=N/nrsOfXogp+9uZhCT2KjBupjoxoEaT1r0unVV/Cr+X48oPSgSC+loUUaGoj2ZW2KE0r
	 QOeBT0tKXZZElZdNKIYfuEwHUZKaHaTUzHR0jfw4zYm5LTlAWDWmBtzo4atDDNhNg7iI4
	 OJz7yQ5b0SYygzhD4kaLhymvJm3YhPnZ94GNr28EnaYwOE5uvllmznwUXMzImQqh0w2cc
	 R88O1lMQuTchrvV5DScZee60YlLfn+pBx88oUXmUM7xdxSpPjnOestdvSYbJN7oyzQeL+
	 LaZ5CI7vVqEtO/7G/88kB+JnJmdWWjXaO6ZbBxmPX6rJSF5qlr9meZVerPKYlBZOi0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bwW4RaMz5YWdGoVSgWBTampD84WT96fdR3qdtXU1yfc=;
	b=UkCBKuLoUsa/5n/+Or6HhePRlxKQtcBjOGvKfHhPRTYQHLX2lZNDxsrkjh8G/Pki3dfG
	 Fzn/aoJSD5AYez+pXNRZbq9/SBUChIM02a/iDIcztkGmbxsEG9qTtetBcepUYVam9a3i5
	 G94z6V9rNEZ+QPE/2kWHi0JHm01aVbEPF8eW1FA1+teF7nIhVGTfqRvOA26v2uIhTBd3w
	 V0Fa07w8gCnvpB2TvUcqf8MdkWhxiO4IRPfoDTAoQNRPXX1Wn9T4+mYWGKbRdfxaNG3IF
	 8Fayloj9f1CAPi7jyIgGbUob6jtBCIHoI7t4cEMzGrZjryWbPoBuoK3bG5IR6q4q8/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 900E11F01566;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485336;
	bh=bwW4RaMz5YWdGoVSgWBTampD84WT96fdR3qdtXU1yfc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FmubS08LgHwe0NOaR8xgv+58R+cvyCBn5JBO7zMAz7ZV9NPwGORcP/KdxOVXgDTpq
	 omtk8K2tQXJJcBOcJIGYBXGrEqLJE6Ct3KAvqryvjAPdpr0XxEsayMfIRxKmXIeDZ+
	 LUnMqURdQjWscy1uXAp7UCZyt8go2aiZN3k7cA7OVi9I3qGp3Y+GarPkBWktiSVmhQ
	 LohqMrp9ksoBwaYlIvOEXgnCCqCUYbIbxhQlYHkectK/gwNv4bymgtvvg9faWdwJw3
	 qZswHpiXJl3LCtRX6LmnP554/0Q/lTkwsS03d8PvNnQJXN1NmnEzwgw+LXNZPobufH
	 G3H0VnByk/30w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1CD5A54A9D;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 17 Dec 2026 06:28:39 +0100
Subject: [PATCH 3/3] ceph: don't trust the result of an OSD read beyond the
 data it carried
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
Message-Id: <20261217-ceph-osd-read-result-v1-3-7267069bd580@clyso.com>
References: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
In-Reply-To: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org, 
 OpenSec Intelligence <security@opensec.in>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485332; l=4113;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=KvOFV63OkBLxnTnebSPc4u743seNUezSWrWaqETmZ1Y=;
 b=gQDgo9khXlqp8GSOJK7WSyVQHkMYcahmynOKuy26tEfAGhnwRyMJTsv0lDnR4Ftbt/A442azI
 0sakQBG2VEUCYTrQ4xLQaz4ePM+M7tocUbiN2htcYcGtDxdGK3g4yjh
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

The read paths take r_result as the number of bytes read without
checking it against the data the reply carried.  An OSD that answers a
READ with a larger result makes:

 - finish_netfs_read() report more than was read: a NULL dereference
   in netfs, or a use-after-free when later replies are received into
   folios netfs already freed;
 - __ceph_sync_read() copy past the end of pages[];
 - ceph_direct_read_write() return 2147483647 for a 4 KiB read;
 - sync and buffered reads return stale kernel memory when the result
   stays within the requested length but exceeds the data received.

Fail a non-sparse read whose result exceeds op->outdata_len with -EIO,
before the read is counted in the metrics.

Tested on a KASAN 7.4-rc2 kernel (init_on_alloc=0) with a test-only
hook that overrides the result of a READ reply; reads as an
unprivileged user:

  case                         without this patch      with it
  buffered, 0x7fffffff         KASAN null-ptr-deref    data right (1)
  sync (no Fc), 0x7fffffff     KASAN OOB, then GPF     -EIO
  readahead, length + 2M (2)   KASAN use-after-free    -EIO or right (1)
  O_DIRECT 4K, 0x7fffffff      returns 2147483647      -EIO
  AIO 4K, 0x7fffffff           returns 4096            -EIO
  sync 4M, length (3)          0.97-1.39 MB stale      -EIO
  buffered, length (3)(4)      7762 B stale in cache   data right (1)

  (1) the readahead fails, netfs reads the folios again
  (2) the reply to the lowest object; the next reply held for 3 s
  (3) the object holds 4 KiB, the rest of i_size is a hole; "stale" is
      the non-zero bytes past 4 KiB (3 runs for sync)
  (4) a 64 KiB read without the patch, three 4 MiB reads with it

Without the hook, buffered, sync, O_DIRECT and AIO reads of 9 files of
0 B to 13 MiB (holes included) match what another client reads, over
msgr1 and msgr2, with and without -o sparseread.

Fixes: f0702876e152 ("ceph: convert ceph_readpage to netfs_readpage")
Cc: stable@vger.kernel.org
Reported-by: OpenSec Intelligence <security@opensec.in>
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/addr.c |  4 ++++
 fs/ceph/file.c | 10 ++++++++++
 2 files changed, 14 insertions(+)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 66aeb41d0a73..7c8d0508a8a3 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -468,6 +468,10 @@ static void finish_netfs_read(struct ceph_osd_request *req)
 	int err = req->r_result;
 	bool sparse = (op->op == CEPH_OSD_OP_SPARSE_READ);
 
+	/* A READ can't have returned more than the reply carried. */
+	if (!sparse && err > 0 && err > op->outdata_len)
+		err = -EIO;
+
 	ceph_update_read_metrics(&fsc->mdsc->metric, req->r_start_latency,
 				 req->r_end_latency, op->extent.length, err);
 
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..61608a238aac 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -1168,6 +1168,10 @@ ssize_t __ceph_sync_read(struct inode *inode, loff_t *ki_pos,
 		ceph_osdc_start_request(osdc, req);
 		ret = ceph_osdc_wait_request(osdc, req);
 
+		/* A READ can't have returned more than the reply carried. */
+		if (!sparse && ret > 0 && ret > op->outdata_len)
+			ret = -EIO;
+
 		ceph_update_read_metrics(&fsc->mdsc->metric,
 					 req->r_start_latency,
 					 req->r_end_latency,
@@ -1396,6 +1400,8 @@ static void ceph_aio_complete_req(struct ceph_osd_request *req)
 		}
 		rc = -ENOMEM;
 	} else if (!aio_req->write) {
+		if (!sparse && rc > 0 && rc > op->outdata_len)
+			rc = -EIO;
 		if (sparse && rc >= 0)
 			rc = ceph_sparse_ext_map_end(op);
 		if (rc == -ENOENT)
@@ -1677,6 +1683,10 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 		ceph_osdc_start_request(req->r_osdc, req);
 		ret = ceph_osdc_wait_request(&fsc->client->osdc, req);
 
+		/* A READ can't have returned more than the reply carried. */
+		if (!write && !sparse && ret > 0 && ret > op->outdata_len)
+			ret = -EIO;
+
 		if (write) {
 			ceph_update_write_metrics(metric, req->r_start_latency,
 						  req->r_end_latency, len, ret);

-- 
2.53.0


