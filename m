Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529531;
	b=BTpRQS6IeFGQlI5Qftt7XtPUryy/zpJj2a0E05OtdmCUPyOH4buMtevyF148s41VAFHb
	 AokdqTBudV8BMQJL5nh+xd9m608ksQBFLdKAu9tTLfI8LAFLH0OJ+5YtBJah6XO7MNryI
	 BWEF4jevow18TNKESXb8cY+EbCJ3fgR9UeW7cRFtVw8o1YGjakKkmZqJMUrvxaBPUYY4Q
	 WE14N97ezQFFmBzXn8xUbBaXumhDnrB498siHebAWFLuzBp/qPUXIkxC/jkEvtBq/H2Yl
	 cZu3a2V+pxV+U6wjRtorYWrjCkq0eY3nVrWlAVoWEkCA9+g/88IGHMSJdNW70xsuvKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529531;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cPNKGN3ILqU4Z2lQPVomAht0krFq7zrJLtKi0RMmFUM=;
	b=wHanRAL+Rf8nvhi7ep9f2yCpgKAesf+f8XcTGgZ0o6EkT05z3FEA8aNThFeX5qbGb/aw
	 nLjwa3HRW6l8GtUagEYEVT+kWzGzE0mJLonL5A8nMALsRbgXFvV3RJQ8C9n/yTGz1TQZb
	 ktdbKR7njzKl4Q9GanoALxh1VGqAc0Umrl6mpj4cAkv5qHfLBFwHrUHZPejsgJphUdSFp
	 Em4x5eiHtXd8CiFKT4dOoM+KJ8liqA1y4zSyCzQOAk2d+Zml1F6RzQ549E3AEln7jfF+U
	 9Y+SBvZf70IRguy7uWc1hUH1G9T/wQ42BKHfIXvb2OXhz2AXJkNkBojZ4dQeP2o/NMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLUkfZNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FB6606A329;
	Thu, 17 Dec 2026 17:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLUkfZNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338F11F000D9;
	Thu, 17 Dec 2026 17:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529530;
	bh=cPNKGN3ILqU4Z2lQPVomAht0krFq7zrJLtKi0RMmFUM=;
	h=From:Date:Subject:To:Cc;
	b=QLUkfZNUU43VMv2OPiR5jsn0KqUQo54bz76KtzO8X8uBIVhdMOSGN+XM8qNrAlkQ8
	 rjdNIfp2TnZ73YgEIZ8B5DaUFBF9k2cbTpJTDVLwNxi4smTwwkloK+FbevOwVYN219
	 2ANC7x8GUGNGBLQ6It9Qdws5iCUFb5eCxfEV0tZKIxmcmja/Obau19CGWZiX7ghlQV
	 vBp77hUf9/Af3SaDWzMZCc94f5MdaqLdxNR+6WRCovns9I1vmcY0i5FnH7XLkOsZjB
	 aZBzbmDFiqZwWuuQssicOKj5ZvIBSRobzZth/Fbbfe0heZK5aZCXCBi1kPsevnivNJ
	 eH9MssCkXEDrA==
From: Nathan Chancellor <nathan@kernel.org>
Date: Thu, 17 Dec 2026 10:45:13 -0700
Subject: [PATCH v2] libceph: Avoid unsequenced accesses to jiffies in
 dump_linger_request()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-ceph-wunsequenced-v2-1-ab00c1284ed9@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32NQQ6CMBBFr0JmbU2nQhNceQ/DopQpVE3BKaCG9
 O4C7l2+5P33F4jEniKcswWYZh99H1ZQhwxsZ0JLwjcrg5JKI2IhLA2deE0h0nOiYKkReW6UxLJ
 xJ+dg3Q1Mzr/35rX6cZzqG9lxC21G5+PY82c/nXHz/vVnFCh0idIWWtamrC934kCPY88tVCmlL
 23je6DFAAAA
X-Change-ID: 20261115-ceph-wunsequenced-44a2019df3ff
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
 Nathan Chancellor <nathan@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3134; i=nathan@kernel.org;
 h=from:subject:message-id; bh=PTLv97Kc6CPea/ehr9a/JvG6GPAKJMkZEW/0up0fDsg=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkq8lv2qT8w8+lr/Tnd2Gjt7OCwqtXfXEIFXFscV1fY7
 aqdcDy8o5SFQYyLQVZMkaX6sepxQ8M5ZxlvnJoEM4eVCWQIAxenAEzkfDMjw0b/hKfnj7UtZ3ui
 s+TQbBH+f4JpP9h37f5ntdHR+7FYoSAjQ08TS1r95gf3tgk/Uy5WnHBa5KLkVK2zxxkVg0o3NVe
 XsQAA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appear in dump_linger_request(),
which can break the build with CONFIG_WERROR=y / W=e:

  net/ceph/debugfs.c:269:42: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
    267 |                    req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
        |                                           ~~~~~~~
    268 |                    lreq->is_watch && lreq->committed && !lreq->last_error ?
    269 |                         jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
        |                                          ^

Per C11 5.1.2.3.p2, accessing a volatile object is a side effect. Per
C11 6.5.p2, unsequenced side effects on the same scalar object are
undefined behavior. Per C11 6.5.2.2.p10/p12, the evaluation of arguments
in a function call are only indeterminately sequenced with regards to
the function call, not each other.

Add a local variable to hold the value of jiffies before the function
call so that there are no unsequenced side effects, clearing up the
warning.

Fixes: a407f9961902 ("libceph: include current latency in debugfs osdc dump")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2200
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Reviewed-by: Alex Markuze <amarkuze@redhat.com>
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
Changes in v2:
- Update C standard references to be more accurate
- Slightly reword commit message based on my improved understanding of
  the standard
- Pick up Alex's reviewed by, as there are no code changes
- Link to v1: https://patch.msgid.link/20261115-ceph-wunsequenced-v1-1-6910c560ba9b@kernel.org
---
 net/ceph/debugfs.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ceph/debugfs.c b/net/ceph/debugfs.c
index b068e25f2acc..82270f0e4d7e 100644
--- a/net/ceph/debugfs.c
+++ b/net/ceph/debugfs.c
@@ -259,14 +259,15 @@ static void dump_linger_request(struct seq_file *s,
 	struct ceph_osd_request *req =
 	    list_first_entry_or_null(&lreq->osd_reqs, struct ceph_osd_request,
 				     r_private_item);
+	unsigned long j = jiffies;
 
 	seq_printf(s, "%llu\t", lreq->linger_id);
 	dump_target(s, &lreq->t);
 
 	seq_printf(s, "\t%u\t%u\t%u\t%s%s/%d\n", lreq->register_gen,
-		   req ? jiffies_to_msecs(jiffies - req->r_start_stamp) : 0,
+		   req ? jiffies_to_msecs(j - req->r_start_stamp) : 0,
 		   lreq->is_watch && lreq->committed && !lreq->last_error ?
-                        jiffies_to_msecs(jiffies - lreq->watch_valid_thru) : 0,
+                        jiffies_to_msecs(j - lreq->watch_valid_thru) : 0,
 		   lreq->is_watch ? "W" : "N", lreq->committed ? "C" : "",
 		   lreq->last_error);
 }

---
base-commit: a407f99619029b76548774af1006319f810bb345
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261115-ceph-wunsequenced-44a2019df3ff

Best regards,
--  
Cheers,
Nathan

