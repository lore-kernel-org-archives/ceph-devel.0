Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796823662;
	b=osHs/Ac2DAK4WynpiBEg54QNlOS8ZmA7MK2Vg1OO2vSCRbgkm4DrMINBzaqWClTVPTsg
	 r3GqwAVjOs5eVBLGVH0u6Xiw1YM2jv+OgNyRpGUjq17CASxjIPe9SNdHyEpv9NkRth+8t
	 GqQWJthHKJAqCEfuKr8P2iKIqwH/N3Wqt88RP9lsr9qCYo+si25MY9H3mdSy/MnMHaaL+
	 uiL8ukZNgtuW+9BIsd4g2t4ZrbRb1Y3olKnOy+Lg02rWJNo+OWpt1jHdAj68tNBwND3v+
	 mvqnlXDyXNRYQS1b2z+smU0djai/+v4FN1jzOJp501gvzRMnKrLIv5mF+VSAQiLIb2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EVfZHcTTof8+Fgzl7BrLl/KTQSCb5xxGkL40VO6Hwb4=;
	b=2mZXuA+OwwnfhMx+R39UeDfG8n1WtZulj4Ys4CcCF14bAFBp0x7n/GfZ01+QBqOcO+Ng
	 QHVFwhQp42crAoaN1zxmoTfyTRMJqyk7PhQWVS8+IxRqK2GKMAFWCrfYYpazSChmW57xJ
	 5bnJe8omCTlTUZBpOb2EJEx+BQsFE9XxAW27122Zm9vxxYfT3/+wLTtfs1gcWE2avaZp4
	 N1IG3S1xmY7nmtRa2O0S3T0trgksjA7cXoXINUkAcqfe5Luc57Y2cTHvkzXwAxJ+zfTdG
	 imSoLqqy/lDNxz2yWBc/3pwmjT0aPEfBmKhgpkiXPGeXOVp7/mHDp690A/Zf92uNx7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWaUkqfH;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461FD606A684;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dWaUkqfH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823662;
	b=enLuU+LY+79PyVKxl/5WczRP3UjwQdru5BiBa+5b0xhNoDTtPfOKtmXvwCKNn7dDtjAd
	 RpKQiNjygZigetugaN/d3+ZD2bcIzfTRnhF0G+8+xBgcgQM6G0wlh/95nKSzm4VrbEhND
	 Pq74bMc4kLkA1tPPYVrWUyBb7bsIOAEYsmYr2Oyz6D0ljGGMVWgnJuAHNXUn7kZvYyIFr
	 a4OPfn3IVwVpRQcpoXuLYxHTkhBHg0SrThSIf/z+nzvS6r28YkshfkwfzbtYALFXnp13i
	 2AIqk2RD3SE2ukESJVVKZW03Otmntd/SRdnvg8VDRL/y6i0ZWaetM9xPZCUM/pPaGTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EVfZHcTTof8+Fgzl7BrLl/KTQSCb5xxGkL40VO6Hwb4=;
	b=dmcLzGtHV0N/gxiTKzJXlJ9Tv0zVxYjyutly3RvGfk5pQUocxxxQVNbMnRFE5nV0scEl
	 /wb/czI2uRRalYFyXqHlaIeG4XU1UVXT57dIH5Q/JTOeZM/xVQ1NWdsL+vGKM04eBjcES
	 0+H/k6zL9xILBoX8G0RmMfybk4yWxoC3lBGy7t2KMVotkGSZLOlvuC1o4MMMjS3pD+aDs
	 MJg7VGdVt8bxXgilt98hXMyJXtkeQGwgKvnwbI6+rP11E0h5GnKWwuuen4TRzcQF1X7qS
	 tokMzkU8zP0WB+2FOP4KrzNmYqK9PEq6t1eu37wb1DluQsXVnBHc0syOXZVpLjdw9NA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 534771F00A04;
	Wed,  9 Dec 2026 13:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823661;
	bh=EVfZHcTTof8+Fgzl7BrLl/KTQSCb5xxGkL40VO6Hwb4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dWaUkqfHxnko/1ylB9XwFXB+X9H/3R53VtNhvwnTFt1vzhprc3QpZDzULycVPBvGU
	 ELbPfoRIp3Uql6QFUyhIea3+qNxt9FuzLPi5XDzC+Fcu5u44kTohGf2gdByoP95w33
	 C8fdtfR9N9DLalOWSm8eUfLGwXFeHKdY+1VuP4Yjh4yA96hDVqdRAueDYMMeJypW9O
	 lDH0/RjnJtlIC5F0TU7xQiyJpPVR0EYmhDRP1rK/suypmnPZTDKgMmZ0RNvFQxvC5N
	 j9ib76ukTrt5FkXAItr+4bmnA+RjLcgvt5cu24zZ/QRGlKpTbiP2l7+Zbrkkn9PQ7D
	 hNk6zdhH3e1yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D41875196E;
	Wed,  9 Dec 2026 13:41:00 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:45 +0000
Subject: [PATCH 02/25] libceph: hold a write while the pool it is sent to
 is full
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-2-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823655; l=4747;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=2V9dHiuSGea60Kw64FIdZIHoAkkUmZ2T8KajccHVsZM=;
 b=sCj3a1zFtNUBaghAfuKNc0KAxphRctWgFKRATQx3oV5OfZ22zIOZjNYD9Yda7P7QaD4Skis7G
 QzUNkPN5jv5A/7nQIBPf6vs9DVp9MpqZpmihFABCy9HgLXvLfhu0wuC
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

calc_target() pauses a write on the full flag of the pool the write is
sent to, the cache tier of a pool that has one, but __submit_request(),
abort_on_full_fn() and scan_requests() looked only at the pool the
request was made for.  A write to a full pool that isn't the one it was
made for was sent all the same, for the OSD to drop, and with
abort_on_full it was not failed with -ENOSPC.  The other way round, a
write that __submit_request() held for the pool it was made for went out
with the next osdmap, as calc_target() found nothing to hold it for.

Look at both pools in all four.  A write waits for the pool it was made
for, as Objecter's does, and for the pool it is sent to.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/osd_client.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 0fe2f298d949..29d739a6200f 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1526,6 +1526,17 @@ static bool pool_full(struct ceph_osd_client *osdc, s64 pool_id)
 	return __pool_full(pi);
 }
 
+/*
+ * A write waits for the pool it was made for and for the pool it is sent
+ * to, which is another one for an object that has migrated.
+ */
+static bool target_pool_full(struct ceph_osd_client *osdc,
+			     const struct ceph_osd_request_target *t)
+{
+	return pool_full(osdc, t->base_oloc.pool) ||
+	       pool_full(osdc, t->target_oloc.pool);
+}
+
 /*
  * Returns whether a request should be blocked from being sent
  * based on the current osdmap and osd_client settings.
@@ -1537,7 +1548,7 @@ static bool target_should_be_paused(struct ceph_osd_client *osdc,
 	bool pauserd = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSERD);
 	bool pausewr = ceph_osdmap_flag(osdc, CEPH_OSDMAP_PAUSEWR) ||
 		       ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		       __pool_full(pi);
+		       target_pool_full(osdc, t);
 
 	WARN_ON(pi->id != t->target_oloc.pool);
 	return ((t->flags & CEPH_OSD_FLAG_READ) && pauserd) ||
@@ -2436,7 +2447,7 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 		   !(req->r_flags & (CEPH_OSD_FLAG_FULL_TRY |
 				     CEPH_OSD_FLAG_FULL_FORCE)) &&
 		   (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-		    pool_full(osdc, req->r_t.base_oloc.pool))) {
+		    target_pool_full(osdc, &req->r_t))) {
 		dout("req %p full/pool_full\n", req);
 		if (ceph_test_opt(osdc->client, ABORT_ON_FULL)) {
 			err = -ENOSPC;
@@ -2445,7 +2456,9 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 				pr_warn_ratelimited("cluster is full (osdmap FULL)\n");
 			else
 				pr_warn_ratelimited("pool %lld is full or reached quota\n",
-						    req->r_t.base_oloc.pool);
+						    pool_full(osdc, req->r_t.base_oloc.pool) ?
+						    req->r_t.base_oloc.pool :
+						    req->r_t.target_oloc.pool);
 			req->r_t.paused = true;
 			maybe_request_map(osdc);
 		}
@@ -2664,7 +2677,7 @@ static int abort_on_full_fn(struct ceph_osd_request *req, void *arg)
 
 	if ((req->r_flags & CEPH_OSD_FLAG_WRITE) &&
 	    (ceph_osdmap_flag(osdc, CEPH_OSDMAP_FULL) ||
-	     pool_full(osdc, req->r_t.base_oloc.pool))) {
+	     target_pool_full(osdc, &req->r_t))) {
 		if (!*victims) {
 			update_epoch_barrier(osdc, osdc->osdmap->epoch);
 			*victims = true;
@@ -3947,6 +3960,13 @@ static bool pool_cleared_full(struct ceph_osd_client *osdc, s64 pool_id)
 	return pi->was_full && !__pool_full(pi);
 }
 
+static bool target_pool_cleared_full(struct ceph_osd_client *osdc,
+				     const struct ceph_osd_request_target *t)
+{
+	return pool_cleared_full(osdc, t->base_oloc.pool) ||
+	       pool_cleared_full(osdc, t->target_oloc.pool);
+}
+
 static enum calc_target_result
 recalc_linger_target(struct ceph_osd_linger_request *lreq)
 {
@@ -3995,7 +4015,7 @@ static void scan_requests(struct ceph_osd *osd,
 		case CALC_TARGET_NO_ACTION:
 			force_resend_writes = cleared_full ||
 			    (check_pool_cleared_full &&
-			     pool_cleared_full(osdc, lreq->t.base_oloc.pool));
+			     target_pool_cleared_full(osdc, &lreq->t));
 			if (!force_resend && !force_resend_writes)
 				break;
 
@@ -4030,7 +4050,7 @@ static void scan_requests(struct ceph_osd *osd,
 		case CALC_TARGET_NO_ACTION:
 			force_resend_writes = cleared_full ||
 			    (check_pool_cleared_full &&
-			     pool_cleared_full(osdc, req->r_t.base_oloc.pool));
+			     target_pool_cleared_full(osdc, &req->r_t));
 			if (!force_resend &&
 			    (!(req->r_flags & CEPH_OSD_FLAG_WRITE) ||
 			     !force_resend_writes))

-- 
Git-155)


