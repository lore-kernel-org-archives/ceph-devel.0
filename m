Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798705244;
	b=csiWqFPursp3nqTnR31hgswJuFCwO5NMszMrsuVy1q0yLmdSNT7BK+daTY9Zyh7TO/WV
	 z0t5z692DVutMlAKV1zP5FyVo+QMFPgZxJi2BHPaxByRh8KQbBdZkR0Yus+Z6Bi8MRTpS
	 pZ5x4RtHV0kxqx/vCu1ZLPmmzoBTtWW5lUTHqM6oZvQi7aOoZBjPnyvG68PdY29wN3znP
	 3tq2l9hWC1aOddkaXXRnLUdMQ4PSdyhy3IP5fX1JsRRYWzBoncn1DDh4viXxI1QLK/6Ea
	 wicYMXUeF42Zg2est8Lr79DXIs/v7sofr87NU/GM5vAm7zap8zGQ0/7nZwcMlxXWqIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705244;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nlEeeD1CMNYvicaRJ660LwU2gt7fyTSwh2903Q3LpTo=;
	b=wFxpyFcgKpyHDLbViLrHHOE0wD9TidoQ8KKZEU7uebGdxwl7Rv/JjxDM6t+Ys/TS38+d
	 KK0igc31zR80jpPWt9IUuq4764lZj5y0aD0Ott0xE31oRzemlCozLB6JQ/mzsss2Ohyfp
	 doZSwoEFnXuZfSH6QvRjxCwYEXn0N2cZ0nBK73Lv46hkeqPQSKTGaQUGh8oJ+f4qiiM9+
	 BNlRiCWPzTYQmVUTygnv2d10d6bLm+YTAxsKNk9bAIz0qrIixeX1RRuwweAl5Ukxaed9C
	 MNuvg0gvDKiGvRPP1KkXPQYb8TVkOQC4UAG2MZV47Frs13kRl/ESsug4S+QDXDC3nyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BJg/w1ra";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A581606A693;
	Thu, 31 Dec 2026 08:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJg/w1ra
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798705243;
	b=CcfeUJT3LgqIjLY5+EBvbAfkSBPERvfNscOmNyaoGiUCJSd4VGYCJCxn8j7meAcnJTnp
	 8QSveITI19UXX2HHlEJyVpVoQw9Q2JmymBbiXAZ3G3q949kMEiMSBTJAkvOltSLKqRRaD
	 xJAnEcu0q7R/bADWnYLvHoTXTY58o5IVcd6Z/S4SsJ7lLiWkBF3qjcylwpSqkDcrMB/rF
	 OYRLf/tJBGIPi9TcRurp2l6h1PxMQe77BydFAQmeSxTlsWh+AbVLP1VU6U1PxKoEjrkNM
	 s9SjSYEpqmUMhpcoILpN+W3O+E0RW4e39nRkjwg7WUhPBeGq82EeE+Czn9SjErrAf/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nlEeeD1CMNYvicaRJ660LwU2gt7fyTSwh2903Q3LpTo=;
	b=VnyXqg4A4yv1mCfNioNuIMLT5AK5BZ0Glz5nebJrEGX0MLghB7wZMtdQfjTTFAUCvGcA
	 UsNHG1c5FnaeOVIrY73qcEg50w2IeY4n7XLR2u+d4xrqepOwjiNobvaqvXvZNYA+D2MnO
	 f7rL0r1Mt5cg2Ah/vqNM8AJLJ5iUPGOHtt5n0ShC/JfUYB8NYkM5uLlsN+Dzq3Lk4Hdmd
	 +wH/Y3EgwJdu20xS+qqTLhti+THHGG8ZHRjIUXgOcBTkfpwU8BPMIVPAnU4oSqqcNaTqL
	 kxW+sTfn4fIZH2BZQV19hH2MLDbXWK1An4GOSTY02icVUKUIONFXR3hQ/XAOLRLPAIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 563A21F000DA;
	Thu, 31 Dec 2026 08:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798705243;
	bh=nlEeeD1CMNYvicaRJ660LwU2gt7fyTSwh2903Q3LpTo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BJg/w1rap5nnbVxSOeX85U+5noTHpFmwm9KrK84kkUPAOU+P7AFzYF5KOJVAWR+Qt
	 lNbqYeIm0mn5A+xqlvQAQW5UOshX+hvKhLOMqFXQ8yamoseqRwT3ZPRFfVtOhcSeut
	 bYBbH7WPFC57Xd0NZAV1r3en1oUWO9P22VNxYcdgiB81D+1Mef3g4HrnP3NsAwiXfF
	 f1ORLayRvCofF9uGSyOroCIHngdhVfC8hE6CSQnHSPU0C1PYmfUzepcP2fyE71JKb2
	 X5xGVNyyw23AED3O1nJhJ41LcfS7hm1VMz+5U3cJsgeLtiX/ljSsplJ37bV/Tz8s69
	 ZJZNzHu0uetHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6C8C58DC8;
	Thu, 31 Dec 2026 08:20:42 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 31 Dec 2026 09:20:31 +0100
Subject: [PATCH 02/11] ceph: make the skip counter of __touch_cap() per CPU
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
Message-Id: <20261231-ceph-scalability-v1-2-75fc86bb7c08@clyso.com>
References: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
In-Reply-To: <20261231-ceph-scalability-v1-0-75fc86bb7c08@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798705239; l=2022;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=w5R55PIdKfNjm3bs5NREOSHxFqXP7UpEaEox2jUjNc8=;
 b=ZCC7bsR7CpR5LYJjp9ZyVLvYVgstR43AjbBwyRMyQ1pFnJ8zMJTmLHwpaPauUnQORGAenAMAq
 KB1gkVEGuLLAK7cB4V1QuIda7WX9Mp6XwrcdjHGnBDTRCGnhS8cnZ8N
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

__touch_cap() moves a cap to the end of the session's LRU only once in
256 calls, to keep s_cap_lock out of the way.  But the counter that
decides it is one static byte: every getattr, permission check and
directory lease check that finds its caps writes it, for all inodes of
all mounts, and so its cache line moves between all CPUs.

Count per CPU.

28 threads, latency in us, median of 5 runs, release kernel, cluster of
three OSDs and one MDS in the same VM; "before" has the patches up to the
previous one:

                    kops/s    p50   p90   p95   p99 p99.9 p99.99    max
stat         before    624   45.6  59.4  62.5  67.6  76.8    113    359
             after     681   43.0  57.3  60.4  65.5  73.7    120    423
stat, deep   before    571   49.2  62.5  66.6  74.8  85.0    109    477
             after     622   45.6  59.9  64.0  74.8  90.1    120    482

"stat" is of one file per thread, each in its own directory below a
common one, "deep" of files in one directory five levels down.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index ee1a6ec684aa..617047ad2aa9 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -962,14 +962,15 @@ int __ceph_caps_issued_other(struct ceph_inode_info *ci, struct ceph_cap *ocap)
  * Move a cap to the end of the LRU (oldest caps at list head, newest
  * at list tail).
  */
+static DEFINE_PER_CPU(u8, ceph_touch_skip);
+
 static void __touch_cap(struct ceph_inode_info *ci, struct ceph_cap *cap)
 {
 	struct inode *inode = &ci->netfs.inode;
 	struct ceph_mds_session *s = cap->session;
 	struct ceph_client *cl = s->s_mdsc->fsc->client;
-	static u8 skip_counter;
 
-	if (data_race(++skip_counter))
+	if (this_cpu_inc_return(ceph_touch_skip))
 		/* skip this call most of the time to reduce lock
 		 * contention; the LRU list is still accurate enough
 		 * for ceph_trim_caps()

-- 
2.53.0


