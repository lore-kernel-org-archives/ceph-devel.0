Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705247;
	b=EDUzZEP9RpZOIwQ8iUoNyGEIi4uTzAudWYzPrgpCsLkP8QtX+DnYXl2cbUfdPIzZe9aQ
	 ZDQMi+hlCh8LIBLsEEnVT/moIOJ3T0ZMqi7v16v4qRtZ1SN+vbtxd3sMPuNVGkLunMSUr
	 t8wbgbTm9R8+N17+uwYx0IcEqnXvU44zLFi8e2RwEXvhf2iOX3mtoGBFWNaZAiGM9r4yW
	 agDkci2TEceWhV7dc+5EaXJQT6N+wAv79AENBlvXuKAV2CnkD4MazTEJd2tBrmjrzDEgu
	 gJ2aEhsEwmXxx7ko2gUX0htQg7nMIIEZRqnead2EiinJazmWmd/yaqjXwyEPNeDzjFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705247;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lFoawUwyPYGPb7cG0CfuyJyGArXq99HjaF5sZaR+D/4=;
	b=Yu352V3EBf9kivgA9MPxDhWh2LUw1eM21y3477RVaABj/KDSNFl6cG9yC6Y77k5i6uGW
	 xnfQ/HVCXky/nLeD5BTKv+9b0HCdsm/8Wz/o/6LV4cHxBW9Li68zwwlwG94UJYpfp8n/8
	 KyqFhga6O3Dm4xfwyE2cbtcX+gLgOJzwAhr1sEmidSBW08t2hyv+IVAnyIAWsTg+PxKQy
	 zFl6iZYAZy99MkipdXiN4KJLHtyHEnUEefzahyZCfGOPw/XwwXVIQ7kfhib5FW3PszPqG
	 aP8JWAXO/Ilo7OLt6P3Hz8+/X6R/3eerUMRZZHXRF8wNsxJ0hEonO/atdDWXw3C/dBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQLBZbOO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ADE60A262E;
	Thu, 31 Dec 2026 08:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQLBZbOO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705246;
	b=k0hjpOOxNEqun8/lpo1Kfq3ZhsRGs7VyOuWP0NrDBytr/0Qn+CDllMmoSaf7P5XlyCOb
	 Xu22h1klmhlUb1rO0n3/CvOgKbOT5XgM79kjO/+QXUPbwIOUxB7UzhwQyXsx8RfQSIQcg
	 PTy+bpvJjbjH5KCSd9seGiEKQYoOch7jw5QZYNiPjCyqDwaxHbwsXSrr0gmupEDYHGm2s
	 AIPwgo7zAvSTwHnE2QDL0PMPbJqjN7/4j/XPM0cxc+NwZ8ijkDOeTS5EITE/poz0MWeo6
	 8s2XKIw14Il4BrJEe4s6+iVsysGXE0Ku8et4UH8502Ztoe1GkWOpRTEnoVfSLLdDi/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705246;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lFoawUwyPYGPb7cG0CfuyJyGArXq99HjaF5sZaR+D/4=;
	b=ZTx1ORYEx9NcKRKjiBafoRmlWiwMRPuk/FYX6zDLBT5cHCQ1vnfuxARSrrGpxjWhsEsQ
	 hn0UdR5woMnxHho2Nii0OWwEoc/89rCbH6BErImfT0pEcDLAy6U+ZlBnxziBTECHKkFsh
	 OtN9i50Keg24iu3NijiwYT7PxUF92XESGty0wQdaetR1UvNUUMBCn4EXqDTUoNcFcsAzh
	 mgM/9Z6DM0RVm0uoEuARPsJEHY1Cx5HU+FnObVGgvX3hN/MxvTszUisKzdWA86X6oeXiu
	 k+u9HvLshl01rFm74ZF56r/NK9MLHZ3GIddgwWyh9zFa93uY2Ma6sR3Wx4YumL/6xxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC0C81F00934;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705246;
	bh=lFoawUwyPYGPb7cG0CfuyJyGArXq99HjaF5sZaR+D/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jQLBZbOOnWdZCGFFHzQ1Dr9IjW1yjDk7k5MPROjK6ceP20T4JrEVQi0kPglBydEWo
	 HGJidK+nh9k3I5r301oDwrEwMmh56vz6LONJ8ijLIci23BK4COTRCAzSDYKNXA3gO7
	 AxAUCnZONsKhfkdZUBoao3hQhm1iIuye0IIhjhgvSEGUJbAhrhbfxPCVT/5eN8WDfK
	 eGJfQrP2ronEZXY1LvAFj81XpRbxKkdmndF/aD37qlrGAU9OuJAkrJhL9K1ZPsaHVg
	 HHAmMw5bI/Q909KI/9Y0QuF24IScF6S3sILBF1bIMjsGLyEnQ+Q1xhT8rIvmjxA0Rs
	 KDC+kjQaX1mpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CAC058DE8;
	Thu, 31 Dec 2026 08:20:45 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:40 +0100
Subject: [PATCH 11/11] ceph: keep i_ceph_lock from putting the last cap ref
 to ceph_check_caps()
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
Message-Id: <20261231-ceph-scalability-v1-11-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=3287;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=J+OM6SPsQ2CwK2+NUlTT9FdiENn2SRo2BfAkDhfHyug=;
 b=ud46u/TKYOo61ssf9Tq8OkLwwF7jMzZ+FxLugAEZmvC1mw7uQHxe/cMz8TY8B9CRtxxV60TJT
 GNbmLPACA1gCWeAjGj7TtyIM7+AbSNnh6gIMgkEL+EF42vZrR3Fb/eK
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When the last reference to a cap is put, __ceph_put_cap_refs() drops
i_ceph_lock and calls ceph_check_caps(), which takes it again at once.
That is what every read and write of a file with no other I/O in flight
does.

Let ceph_check_caps() take the lock and call __ceph_check_caps(), which
wants it held and drops it, and call that one directly from
__ceph_put_cap_refs().  The checks are the same, only that nothing can
change any more between the put and the check.  The asynchronous variant
still queues the work after dropping the lock.

A cached read of 4 KiB takes 2618 instead of 2640 instructions in the
kernel.  How fast it is depends as much on where the linker puts the code:
one and the same source gives 643 to 685 kops/s if only the link order of
fs/ceph is shuffled.  The mean over eight such orders, one thread, release
kernel, in kops/s, with the 95% range of the change:

                 before  after
read, own file    682.5  689.9  +1.1%  [-0.4%, +2.6%]
read, shared      684.9  702.0  +2.5%  [+1.2%, +3.7%]

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 8676f7f69ff6..ee4a17532db4 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -2363,8 +2363,11 @@ bool __ceph_should_report_size(struct ceph_inode_info *ci)
  *    further delay.
  *  CHECK_CAPS_FLUSH_FORCE - we should flush any caps immediately, without
  *    further delay.
+ *
+ * Called with i_ceph_lock held, drops it.
  */
-void ceph_check_caps(struct ceph_inode_info *ci, int flags)
+static void __ceph_check_caps(struct ceph_inode_info *ci, int flags)
+	__releases(&ci->i_ceph_lock)
 {
 	struct inode *inode = &ci->netfs.inode;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(inode->i_sb);
@@ -2381,7 +2384,8 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 	bool queue_writeback = false;
 	struct ceph_mds_session *session = NULL;
 
-	spin_lock(&ci->i_ceph_lock);
+	lockdep_assert_held(&ci->i_ceph_lock);
+
 	if (ci->i_ceph_flags & CEPH_I_ASYNC_CREATE) {
 		set_bit(CEPH_I_ASYNC_CHECK_CAPS_BIT, &ci->i_ceph_flags);
 
@@ -2667,6 +2671,12 @@ void ceph_check_caps(struct ceph_inode_info *ci, int flags)
 		ceph_queue_invalidate(inode);
 }
 
+void ceph_check_caps(struct ceph_inode_info *ci, int flags)
+{
+	spin_lock(&ci->i_ceph_lock);
+	__ceph_check_caps(ci, flags);
+}
+
 /*
  * Try to flush dirty caps back to the auth mds.
  */
@@ -3765,16 +3775,19 @@ static void __ceph_put_cap_refs(struct ceph_inode_info *ci, int had,
 			flushsnaps = 1;
 		wake = 1;
 	}
-	spin_unlock(&ci->i_ceph_lock);
 
 	doutc(cl, "%p %llx.%llx had %s%s%s\n", inode, ceph_vinop(inode),
 	      ceph_cap_string(had), last ? " last" : "", put ? " put" : "");
 
+	/* every read ends here: do not drop the lock just to take it again */
+	if (last && mode == PUT_CAP_REFS_SYNC)
+		__ceph_check_caps(ci, 0);
+	else
+		spin_unlock(&ci->i_ceph_lock);
+
 	switch (mode) {
 	case PUT_CAP_REFS_SYNC:
-		if (last)
-			ceph_check_caps(ci, 0);
-		else if (flushsnaps)
+		if (!last && flushsnaps)
 			ceph_flush_snaps(ci, NULL);
 		break;
 	case PUT_CAP_REFS_ASYNC:

-- 
2.53.0


