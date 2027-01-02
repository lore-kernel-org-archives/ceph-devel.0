Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798858265;
	b=xPXm5TgqjHlQ31CDRrwfghEQJ4vfSeN/JCSt/szl1Ep+wdituvNryGY1qKya+g26MImf
	 tQxmJZu0u8n9ZaIv3NewvMB9rWDyTMv0f6zo9F/2W/Z09gYKWTs3sHyyDvYkzGbWqRzKy
	 Ne94qrT3k1qvT+3BvnXILb2dzuLC9/zEZhlhgue0RVRcfhTZaSNY0JPf4B+0DJBqfHuD5
	 JTMxt1xFZF9bNacL7M3QNrtoXK//s2qrvuxvXKeMKAFqT62pdZbQFS9JhMCdSJ5jqzP5r
	 sT+QcBAPRjTtrMWYbl0MBdYT6j616ASoTVMZOI1wKVB3uQXf8BwJy/9Vfgr1z/4MCRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858265;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16ylERWNNaRuUiGqdwh/pbOaPlSd9bRWSMnSwU8Xck8=;
	b=LEQXPjdID1ngvP5ticTt1m/+D7lnPxKtEb/lfAK6VLzRjzeNrwjYfNGODnR21nxnO3EI
	 4QHWPPqY5xdr+DxnfDK50Pez1fbj3W1mmwfP3QwRN7QFaUoVPd4leQS+qX6/bYaSBvT/S
	 3PsRVucfiH4/n7BuytlHZQ/MhzbB3+jLsgPwPM66islzTVRGm0fg+7mf3tFVpUFantKyG
	 7n1HQjUBTAGaXf7dwlRlaxfctVKuWxdR5u0+oFOGbdD3+6dNMNhK5lmhYbsolhoZPaSE1
	 OaCSOAoYqkYVE1pyRG4gosC7iy2sLnDtUY3qxD5a6u3JZHMY4VHAqKgUCIjmcz5Thyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kW0Aiabn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B91606A31F;
	Sat,  2 Jan 2027 02:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kW0Aiabn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798858264;
	b=VHYE3OUHsco/LFu+MzDKjMeR2/HVHSDupErfNsjHd38xScv8mdoAzDaAT7BNUILeDxvb
	 BCtoULlXNZM9a5WRSF8f8K5YZoxPdViOEGiJXhEHhxgz87b8VddfTYSNxwQnICi/u7vk1
	 vT04wyHMoKsqocSwt5zORo9DYhTotCQIC4yU7CV4hiFKiY+u1MVUeM5f047uXozjhgUj7
	 8SBUIGZeMSYMUT/+BVlLiya2SNAq3YHeQUjI1Lc3FY73irXA/6ngZ4iSQoPf9CSQTuI9B
	 toQAztySvPftXwP/8LD2OrQqODe8H7HjX305FqpssBkFRdmI75h2r9PlK/WUBDrfsSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798858264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16ylERWNNaRuUiGqdwh/pbOaPlSd9bRWSMnSwU8Xck8=;
	b=usjz3EVQJJFBDJAasP4VFMyS4t+WcpjFFpLiQGvrfDW1Z1QmgaP4bAKEOweaT2FDfpKT
	 I1StsRgmsDjxiQD9Z9PDmiQ/yhUruMM3IrFvdX7XkdJILc4HJ/X6+M9sjfDSIBSUBcdG+
	 yBtNQS5N5Fyyoeo7YsVbqPmJUxPXPWF5qyNGhbmlwol5v0NbBLEDwoJ/v/pFFHO+8rRSM
	 u6SQrvLkW976BuAlQ1SFwfnAbM/Ax+E5akbzIwODhMp4WIMj6eHZLs9L2dc9FFqhSvvEp
	 /3Ap20mqyfTqFbCj1dGUAbfTpbXg1Xk1Xgz8SzTSfUaZz+XhulrQChW1q9f5l5F/hgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFD531F000C4;
	Sat,  2 Jan 2027 02:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798858264;
	bh=16ylERWNNaRuUiGqdwh/pbOaPlSd9bRWSMnSwU8Xck8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kW0Aiabn4o5gEPR6zY779M6jeMzAzlOe185FU/VrwJP1dFEUM9VuvFaKwUDVVqxmh
	 A31hairyhEsGEOE8iP4V/3iHUoW04UqLn+cXtz2Pxinh4E3Je0NqoGhEx9MWm8eYoF
	 bKYbjGGZ0R/hcV44QEcnXfYxe2Lq+uVNnymrdm/3rlPB3GhB5BZGROehq0ettywnkM
	 Pceb1ldZ5/hhpaauiya+w666cRHnVY6MfJqHfAPD8BEF7HaL2DtcQDlrfuWd8eGHoT
	 iejSUrSZA2FMGPnxv+jqMtO3yX2NzDRAi0nbUQsJbYiXJlnDGMn5IQKjPtx7zGLoeo
	 MUKby2sf3pbsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68637593F0;
	Sat,  2 Jan 2027 02:51:03 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 02 Jan 2027 03:50:27 +0100
Subject: [PATCH] ceph: get the dirty range of a lazy I/O write in
 write_begin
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
Message-Id: <20270102-ceph-lazyio-dirty-range-enomem-v1-1-989b4e4f0687@clyso.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQqDMBCF4avIrDsQR1ToVUoXaTLWKTWRiS1V8
 e6muvzg8b8VEqtwgmuxgvJXksSQUV4KcL0NT0bx2UCGWlMaQsdjj2+7zBLRi04z6jHjEAcekJq
 uqhtTk7cV5Mio3MnvOLjdT6fP48Vu+ldh23bcgOGdggAAAA==
X-Change-ID: 20270102-ceph-lazyio-dirty-range-enomem-26f356052da3
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798858229; l=3528;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=wLd+rTzmwvEWPnsdHltvtMtkGO6T8yXqrqX87gycwHw=;
 b=C1dN67uBMG2zDf3fZplgTHMMW/Vyy1cbw9KrFaRjNeWrIG9gbsyBQ3OamZQJACZ+pEpjPlIWJ
 I+M368wUY4GA8ySvyiSDc+6erwDUeGfFO9wfpllYRhE5BX49MgWFDVZ
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

With lazy I/O the page around the data of a write may be stale: another
client may have written there.  So a lazy I/O write into part of a clean
folio gives it a dirty range, and writeback sends only that.

ceph_write_end() allocates the range, unless the folio was not read in.
If that fails, the whole folio is written back, and the stale bytes
overwrite the data of the other client.  A small GFP_NOFS allocation
hardly ever fails, but if it does the data is lost without an error.

Allocate the range in ceph_write_begin(), where the write can still fail
with -ENOMEM.  ceph_write_begin_noread() has mostly allocated it already,
and it was freed again if the folio turned out to be uptodate: pass it on
instead, and note in it whether the folio was read.

Tested with a test-only parameter that makes the allocations fail.  Client
A has a clean page cached, client B changes 100 bytes of it, then A writes
100 other bytes of the page while the allocation fails (KASAN kernel, both
mounts with -o lazyio, Ceph main 764a27d2e60b, 20 tries):

                           without this patch   with it
  write of A                         succeeds   -ENOMEM
  data of B lost                           20         0

With the patch A's write then works when it is tried again.

Fixes: 56102721df82 ("ceph: write back only the dirty bytes of a lazy I/O write")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
The commit this fixes was merged after v7.4, so there is no Cc: stable.
---
 fs/ceph/addr.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 7ded6c7d5bc8..34903c43c0cb 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -91,6 +91,7 @@ struct ceph_dirty_range {
 	struct ceph_snap_context *snapc;
 	unsigned int start, end;	/* dirty bytes within the folio */
 	bool whole;			/* dirtied as a whole after all */
+	bool noread;			/* from ceph_write_begin_noread() */
 	struct rcu_head rcu;
 };
 
@@ -2557,13 +2558,25 @@ static int ceph_write_begin(const struct kiocb *iocb,
 		}
 	}
 
-	if (noread) {
-		/* not read: ceph_write_end() starts or widens the range */
-		*fsdata = dr;
-	} else {
-		kfree(dr);
-		folio_wait_private_2(*foliop); /* [DEPRECATED] */
+	/*
+	 * ceph_write_end() starts the range of a clean folio, and cannot fail
+	 * the write any more: get it now, or the folio would go out whole,
+	 * other clients' data with it.
+	 */
+	if (lazy && !dr && !folio_test_dirty(*foliop) && !IS_ENCRYPTED(inode)) {
+		dr = kmalloc_obj(*dr, GFP_NOFS);
+		if (!dr) {
+			folio_unlock(*foliop);
+			folio_put(*foliop);
+			*foliop = NULL;
+			return -ENOMEM;
+		}
 	}
+	if (dr)
+		dr->noread = noread;
+	*fsdata = dr;
+	if (!noread)
+		folio_wait_private_2(*foliop); /* [DEPRECATED] */
 	WARN_ON_ONCE(!folio_test_locked(*foliop));
 	return 0;
 }
@@ -2582,7 +2595,7 @@ static int ceph_write_end(const struct kiocb *iocb,
 	struct ceph_client *cl = ceph_inode_to_client(inode);
 	struct ceph_dirty_range *dr = fsdata;
 	bool check_cap = false, was_dirty, lazy = ceph_file_is_lazy(file);
-	bool noread = dr;
+	bool noread = dr && dr->noread;
 
 	doutc(cl, "%llx.%llx file %p folio %p %d~%d (%d)\n", ceph_vinop(inode),
 	      file, folio, (int)pos, (int)copied, (int)len);

---
base-commit: 5f079b892c317c89c2dbc0d0135e55b33d11a9dc
change-id: 20270102-ceph-lazyio-dirty-range-enomem-26f356052da3

Best regards,
--  
Xiubo Li <xiubo.li@clyso.com>


