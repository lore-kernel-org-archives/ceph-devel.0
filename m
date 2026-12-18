Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569444;
	b=RQtT0SfuqB5ZAmB3KXzyArh4HSNKLtLwvuT8/Pw1kzQO7XvKkV5wfgk/cyBnh27EqBGX
	 BQ86wDNbtPmaN+nJAosv9gSwWb28RccR1FaaDNcQhIXLM6YMES2g9m4LWtdcvGCq8Weuo
	 pe8fE8v3dpuZckS0rU9ok5GlW/yNUFA2iPXW38TRAVOYyFVsggsx5d8livHWoonaoShrT
	 DPoGetbO8TP+yebiY30CdK554n2Wppz1MIkSSpBkcvUCcpsfl8n+cKhLjp6q2uNj92JwD
	 VFe3k0xDYmgeBjwgKRzffVMnbyl7+bc6xULIcTBztmy/Mm9R0SfXn94KL8Q53rDCI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569444;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iTrcWaIT9w4W6AOFR481A0fpwbOJ5609ncA26FvMhBo=;
	b=IOakqMaCSRjzOVoUrU2/r+7HVugFcV/0Utc6mfjXpa4pPZ6+d3JuGlibNZtbtm7l98oC
	 wlEpBr84EsQ4rrot5uHLdbV5u/v2oemhoIQRtEuPenuYgzQKpgRfL+1Qjge1F1iKc8tqz
	 uDgReVrYzzbyI+0sMMcN3pfOYW2i3FVj6QikZntXNkyr36Z8Tq2z1k+vFLI980CpFU6Ur
	 SNo2T6ZvjadNZ2/xtaHGJT7zlj3wUPgDoaCzRivgqMfmAHcMtnUcd+FjnjvOU0yNr3/XT
	 rxmKutnbXagmj9hqdKb/VJc2gjj3f1ovRH7K01QYRLj7kyN2lLEE7mNoQL9yOZgC/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="eoodFCv/";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA41606A31D;
	Fri, 18 Dec 2026 04:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eoodFCv/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=iT
	rcWaIT9w4W6AOFR481A0fpwbOJ5609ncA26FvMhBo=; b=eoodFCv/PIDAdwmUkL
	cuHBmeafBHWOnViPOymvGNv4SW/v+nXHNZY3mnH90sBQ5YsVAvRaeJSBUrSZGlsb
	MI0Ul+EITT/kpt7bqr+MahxEj7LbONWjMcw3XXepMsyl5WGAHnGkt6lDZJNTdH0R
	W19t/SjI6D8G8WvFpc2ga6Xoc=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBnt5GFuyRrIpMcMg--.13536S2;
	Fri, 18 Dec 2026 12:50:14 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Ilya Dryomov <idryomov@gmail.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] ceph: validate split array counts in snap messages
Date: Fri, 18 Dec 2026 12:50:13 +0800
Message-ID: <20261218045013.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PygvCgBnt5GFuyRrIpMcMg--.13536S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF4fWryrKr45uF4rJFy7KFg_yoWfAFWDpr
	W5Ca4kGr4kJF4Igws2qF40gF9Yk3yrJFy2yry5JryxCan0gr1ftF1xK34UXa42krn2v34j
	qr4jyFW3KF1jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zibdb5UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gfzMmsku4f7xAAA3k

struct ceph_mds_snap_head carries num_split_inos and num_split_realms
followed by two arrays of __le64.  ceph_handle_snap() reads both counts
into signed ints:

	int num_split_inos, num_split_realms;

	num_split_inos = le32_to_cpu(h->num_split_inos);
	num_split_realms = le32_to_cpu(h->num_split_realms);

and both the SPLIT and the non-SPLIT branch skip the arrays with

	p += sizeof(u64) * num_split_inos;
	p += sizeof(u64) * num_split_realms;

before validating anything.  sizeof(u64) has type size_t, so on 64-bit
a count with the top bit set, e.g. 0x80000000, is converted to
0xffffffff80000000 before the multiplication.  The product is computed
modulo 2^64 and the pointer is adjusted by 2^64 - 2^34, i.e. p moves
back 16 GiB instead of forward.  On 32-bit builds the size_t
multiplication can wrap as well; for example 0x20000000 * sizeof(u64)
becomes 0 and p does not advance over the arrays at all.

ceph_has_room() only checks end >= p and n <= end - p, so a pointer
below the message passes: end - p is then a large positive value and
ceph_update_snap_trace() decodes the first snap realm from
front.iov_base + sizeof(*h) - 16 GiB.  Depending on the target address
this faults, or silently decodes unrelated kernel memory as realm
state and perturbs the client's snapshot bookkeeping.

A malicious or compromised MDS can trigger this with a 24-byte
unsolicited CEPH_MSG_CLIENT_SNAP (any op; split and trace_len are
irrelevant) against any client that has a session with it.  The
client does not need to do anything.

Compute the combined size of both arrays with size_mul()/size_add(),
which saturate on overflow, so negative counts and the 32-bit size_t
multiplication wrap are rejected, and check it against the message
before p is advanced.  This is the same style as the size_add()/
size_mul() fix for the snapid array counts in ceph_update_snap_trace().

Keep the existing error semantics of each branch:

- SPLIT: arrays that do not fit already ended up at ceph_handle_snap()'s
  bad label through the ceph_decode_need() for the realm info, so the
  new check goes there too.  It runs before the split realm is looked
  up, so no realm reference has to be dropped.

- non-SPLIT: arrays that run past the end of the message used to make
  ceph_update_snap_trace() fail on the first realm, which fences I/O,
  tries to blocklist the client and makes ceph_handle_snap() close the
  sessions.  Simply dropping the message here would let writes continue
  with a possibly stale snapshot context.  Factor the fence/blocklist
  code out of ceph_update_snap_trace() into ceph_snap_trace_fence_io()
  and use it for this case as well, then set close_sessions so that the
  existing cleanup closes the sessions after snap_rwsem and the stopping
  blocker have been dropped.

Verified by code inspection and by a standalone program that
reproduces the 0x80000000 -> -16 GiB pointer adjustment; no KASAN
runtime reproduction was performed.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---

Changes in v2:
- Non-SPLIT: a split array overrun now fences I/O, tries to blocklist
  the client and closes the sessions, as a corrupted snap trace did
  before, instead of only dropping the message (Alex Markuze).
- Factor the fence/blocklist code out of ceph_update_snap_trace() so
  both paths share it.
- Do the bounds check in each branch, before p is advanced.
- Add the 32-bit wrap example (0x20000000) to the commit message.

v1: https://lore.kernel.org/r/20261210040643.20-1-shxzhaosr@163.com

 fs/ceph/snap.c | 82 ++++++++++++++++++++++++++++++++++----------------
 1 file changed, 56 insertions(+), 26 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968a..a73ffa2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -769,6 +769,40 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 	doutc(cl, "%p %llx done\n", realm, realm->ino);
 }
 
+/*
+ * When receiving a corrupted snap trace we don't know what
+ * exactly has happened in MDS side. And we shouldn't continue
+ * writing to OSD, which may corrupt the snapshot contents.
+ *
+ * Just try to blocklist this kclient and then this kclient
+ * must be remounted to continue after the corrupted metadata
+ * fixed in the MDS side.
+ *
+ * Called with snap_rwsem held for write.  The caller is responsible
+ * for closing the MDS sessions once snap_rwsem has been released,
+ * since ceph_mdsc_close_sessions() takes snap_rwsem itself.
+ */
+static void ceph_snap_trace_fence_io(struct ceph_mds_client *mdsc,
+				     const char *caller, int err)
+{
+	struct ceph_client *client = mdsc->fsc->client;
+	int ret;
+
+	lockdep_assert_held_write(&mdsc->snap_rwsem);
+
+	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
+	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
+	if (ret)
+		pr_err_client(client, "failed to blocklist %s: %d\n",
+			      ceph_pr_addr(&client->msgr.inst.addr), ret);
+
+	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
+	     client->monc.auth->global_id, caller,
+	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
+	     ret ? "" : " was blocklisted, ",
+	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
+}
+
 /*
  * Parse and apply a snapblob "snap trace" from the MDS.  This specifies
  * the snap realm parameters from a given realm and all of its ancestors,
@@ -787,11 +821,9 @@ int ceph_update_snap_trace(struct ceph_mds_client *mdsc,
 	struct ceph_snap_realm *realm;
 	struct ceph_snap_realm *first_realm = NULL;
 	struct ceph_snap_realm *realm_to_rebuild = NULL;
-	struct ceph_client *client = mdsc->fsc->client;
 	size_t snaps_len;
 	int rebuild_snapcs;
 	int err = -ENOMEM;
-	int ret;
 	LIST_HEAD(dirty_realms);
 
 	lockdep_assert_held_write(&mdsc->snap_rwsem);
@@ -911,27 +943,7 @@ fail:
 		ceph_put_snap_realm(mdsc, first_realm);
 	pr_err_client(cl, "error %d\n", err);
 
-	/*
-	 * When receiving a corrupted snap trace we don't know what
-	 * exactly has happened in MDS side. And we shouldn't continue
-	 * writing to OSD, which may corrupt the snapshot contents.
-	 *
-	 * Just try to blocklist this kclient and then this kclient
-	 * must be remounted to continue after the corrupted metadata
-	 * fixed in the MDS side.
-	 */
-	WRITE_ONCE(mdsc->fsc->mount_state, CEPH_MOUNT_FENCE_IO);
-	ret = ceph_monc_blocklist_add(&client->monc, &client->msgr.inst.addr);
-	if (ret)
-		pr_err_client(cl, "failed to blocklist %s: %d\n",
-			      ceph_pr_addr(&client->msgr.inst.addr), ret);
-
-	WARN(1, "[client.%lld] %s %s%sdo remount to continue%s",
-	     client->monc.auth->global_id, __func__,
-	     ret ? "" : ceph_pr_addr(&client->msgr.inst.addr),
-	     ret ? "" : " was blocklisted, ",
-	     err == -EIO ? " after corrupted snaptrace is fixed" : "");
-
+	ceph_snap_trace_fence_io(mdsc, __func__, err);
 	return err;
 }
 
@@ -1031,6 +1043,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
 	int num_split_inos, num_split_realms;
+	size_t split_len;
 	__le64 *split_inos = NULL, *split_realms = NULL;
 	int i;
 	int locked_rwsem = 0;
@@ -1054,6 +1067,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
+	/*
+	 * The split inode and realm arrays follow the header.  The counts
+	 * are signed ints, so a value with the top bit set would move p
+	 * backwards when the arrays are skipped and defeat the end of
+	 * message checks in ceph_update_snap_trace().  size_mul() and
+	 * size_add() saturate on overflow, which also catches negative
+	 * counts.  Both branches below check this before advancing p.
+	 */
+	split_len = size_add(size_mul(num_split_inos, sizeof(u64)),
+			     size_mul(num_split_realms, sizeof(u64)));
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1066,6 +1090,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
+		ceph_decode_need(&p, e, split_len, bad);
 		split_inos = p;
 		p += sizeof(u64) * num_split_inos;
 		split_realms = p;
@@ -1145,10 +1170,11 @@ skip_inode:
 		 *
 		 * Skip both lists just in case to ensure that 'p' is
 		 * positioned at the start of realm info, as expected by
-		 * ceph_update_snap_trace().
+		 * ceph_update_snap_trace().  If the lists run past the end
+		 * of the message, treat it like a corrupted snap trace.
 		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
+		ceph_decode_need(&p, e, split_len, bad_trace);
+		p += split_len;
 	}
 
 	/*
@@ -1174,6 +1200,10 @@ skip_inode:
 	ceph_dec_mds_stopping_blocker(mdsc);
 	return;
 
+bad_trace:
+	/* same handling as a corrupted trace in ceph_update_snap_trace() */
+	ceph_snap_trace_fence_io(mdsc, __func__, -EIO);
+	close_sessions = true;
 bad:
 	pr_err_client(cl, "corrupt snap message from mds%d\n", mds);
 	ceph_msg_dump(msg);
-- 
2.53.0

