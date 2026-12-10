Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878215;
	b=AUMEmaoMd3GhjOuh3tRJlVoO67DhJ7UjnT9z5HAVlxUhMAgGUQgi/vxjI4l3M9cnNpva
	 Xo1Ju7vI0SD2lE6haIhAfAGhla4FrbpVdjxmDgPlna70kCHEWeTuYf+jhJXE6bsYW1Nxf
	 GnVKHezzAdfFJBNysAAU2rFehsIwkmeToz2PkCjkgvHN+sr68DykZrj/mcc2bVodbiTKw
	 /89dPGuZa+Jbq5IbxPikqDYZAt2YZ/q3exaYkevytc68ke1wP98TO6PA9MGdkxJFAR3gl
	 4Jr+Y7sZ3CDl5qURsHnh8YuP2oNHV/QxTPdKDFEL5YaXrCchZrgx+zH9Lmsq8diAfBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878215;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Lh3PoCbjg9NKSJD8fz9J+mbkfxsvrTk/me37DvGxgMw=;
	b=yWGLz1wyXInTqFiFWaxZkJWyp0G68wZ0DVgVv2ht4aC5WyIJLAxlsr1v7Z8o5yez5bqm
	 UdomHRJnIvTVRMGSM/9vtu8Kwn/ige+n2ZCfUu+y1VfYkEF0NwormfxsDOSKGlyeeDqeb
	 ZuLiQaUcGnv1gkbdK4LL4rf2XyOCv1wSAVsXKXYXwXlvlILJ0jZiySfKBsO+ijZYSTm+y
	 rjYWT4ge7uRjmJTWI0QVVlhnIBfvCbKMp0tDfsVfdvymlZQVvepte+Dz5VQARrKVVZIL/
	 Ldw9oCI5GVEG6ZdMrHz1imv+HA5CXDxWY84VfTgYH+yrjolKiBu16gip9CVxxo6Jpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G0YCvVh+;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D1F606A327;
	Thu, 10 Dec 2026 04:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G0YCvVh+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Lh
	3PoCbjg9NKSJD8fz9J+mbkfxsvrTk/me37DvGxgMw=; b=G0YCvVh+eyJ74FUrmK
	z9Iqn5purSBcjDABzMUEnDwAUpLYv0Qt28dMFxarvEaABOARaUafPFKwTZSHuhd2
	+Dsi+piAeSha+wJUNX7fl2OPkibDeKi+1EH7hi+julKBvGFwyrhuSelNifgTPb7M
	yACNNYPzdiPNlrIBySzLc5asI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXxKNmLxprkFmzKw--.60204S2;
	Thu, 10 Dec 2026 12:49:43 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Ilya Dryomov <idryomov@gmail.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] ceph: validate xattr blob presence in cap messages
Date: Thu, 10 Dec 2026 12:49:40 +0800
Message-ID: <20261210044940.20-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgBXxKNmLxprkFmzKw--.60204S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw43JFW5Ar1fuFW3Ww17Jrb_yoW5WFyrpF
	WxKryfGrs5Xasru3s2yw1jv3WFk395WFyUKrW2ywnIya15XF1fKryFk3y5Kr9F9r1DJ34q
	9r1qqayDJF45Xa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zibdb5UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gdGhGsaL2eL0AAA3J

ceph_handle_caps() uses h->xattr_len from the message front to decide
whether a cap message carries a new xattr blob, but the blob is the
message middle segment.  The messenger only allocates msg->middle when
the message header's middle_len is non-zero (both msgr1 and msgr2), and
h->xattr_len is never cross-checked against it.  A CLIENT_CAPS message
with xattr_len != 0 and middle_len == 0 therefore reaches
handle_cap_grant() with xattr_buf == NULL:

	ci->i_xattrs.blob = ceph_buffer_get(xattr_buf);

and ceph_buffer_get() unconditionally does kref_get(&b->kref), so the
client crashes.

The sender is normally a trusted MDS, but a malicious, intermediate, or
buggy MDS can send such a message for an inode the client has cached;
for GRANT/REVOKE the client also needs a cap from that MDS, while the
IMPORT path only needs the inode.  The client does not need to do
anything.  This is a robustness fix rather than a security boundary.

Reject the whole message in ceph_handle_caps() before any state is
changed when xattr_len is non-zero but the middle segment is missing or
has a different length.  This covers GRANT, REVOKE and IMPORT.  Keep
the NULL guard in handle_cap_grant() as defence in depth.

Reproduction: a patched MDS (or fault injection) needs to send a
CLIENT_CAPS GRANT for a cached inode with xattr_len != 0 and
middle_len == 0; mounting a KASAN kernel client and triggering a getxattr
is not required.  The NULL dereference was not reproduced at runtime
here; this was found by code inspection.

Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 fs/ceph/caps.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 3527e56..2de50ef 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -3918,7 +3918,7 @@ static void handle_cap_grant(struct inode *inode,
 	}
 
 	if ((extra_info->issued & CEPH_CAP_XATTR_EXCL) == 0 &&
-	    grant->xattr_len) {
+	    grant->xattr_len && xattr_buf) {
 		int len = le32_to_cpu(grant->xattr_len);
 		u64 version = le64_to_cpu(grant->xattr_version);
 
@@ -4710,6 +4710,20 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 	if (msg->front.iov_len < sizeof(*h))
 		goto bad;
 	h = msg->front.iov_base;
+
+	/*
+	 * The xattr blob lives in the middle segment, which the messenger
+	 * only allocates when the message header says it is non-empty.
+	 */
+	if (le32_to_cpu(h->xattr_len) &&
+	    (!msg->middle ||
+	     msg->middle->vec.iov_len != le32_to_cpu(h->xattr_len))) {
+		pr_err_ratelimited_client(cl,
+			"mds%d caps msg xattr_len %u mismatch\n",
+			session->s_mds, le32_to_cpu(h->xattr_len));
+		goto bad;
+	}
+
 	op = le32_to_cpu(h->op);
 	vino.ino = le64_to_cpu(h->ino);
 	vino.snap = CEPH_NOSNAP;
-- 
2.53.0

