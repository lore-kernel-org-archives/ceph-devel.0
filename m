Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823668;
	b=xgWEzlDhBXe2c6eyRA6pgbtSVybpl4h956dNkRhAafOf/NI9KOBDlfRgF1HRRuJCoivB
	 nC0At7PErSVxaHeA3Xzcww5PRq/3WbaOWaHkMcg23NQWA+KQl2aZGSAlAZf+96gsswieN
	 i9IFnXcKIE6SrlZ6spxu8APtxaAn9IKuZm7aG8PSvsJgJmCQpTXSART2rx4pfxUlxlPAU
	 98+lSh2DWkPMT95rgxkB/TOIjRH2y7BTcgp5yv1BjxbntDNyXDBRtxW2aNhPuHFosqyC9
	 vW05nflt61yveIrrtk3TKgROPM/6Thy9Dozuqf404t12EpQqkXakcOZSYyjfrnS9moA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6maOKrqM/5zelpCIBbqAe1+7f/H+DKscxFVDAH6jnog=;
	b=HB0k8KGTpTmIr/D+WdAGWUL+j6Bg7IcV/AmMvYcAdDgrxoFwdGhtrSQHSDUNR8eMkO9W
	 cKl8yXYcYJjo8ZbYVAaWxAAiA3YTETudGgqVT+6zULDLsst/fO/CoqXTyxxMh0E4hXTwb
	 yFGUEC936XOmEz4Pd4GoR8wUrz/dIiDd+nRRc1qzbyNh8xBj5rDekXjeVfXg0a7kLRsXt
	 onDP17/jse6zpbpCYT3ogAw5Yeq2icuxiKbdpeHZ9R1k9WZSxUN1EFHi/ev6HZriUVjU3
	 /yCqhJBxKg0e0d5w6hEK6G3Yu14rDcpFYLAjEQUf+uEBAvGsdP3jzaThsIh0P2+xFiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4PB6J5u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D546260A6F44;
	Wed,  9 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4PB6J5u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823668;
	b=EWdjnoQacqaq9pgTGAdh59QCdrqFsYoE6IujPLdDyT280WMXXbBgSsUoTHY6VAk8f0Z2
	 BnwP8XLk0UmAyZIxnzKk8a6D55jj4MTMyfjhHTkRHJTRJjzS7Pi8qkRgMrqEoC6OdXL9u
	 OEtGQ7amXAey9GUsNZRf6IhgErihHXaRMzrBn5v+hrsgQw7ClbcRNLCYmjVsQMHPjX60e
	 yabVrGal8jgZx/K084p6gHf0Ycu8gfLlrbeRVyDoNRc7b9T8VKVgwhDUZ74pTz09hR70i
	 NlrNPFPkQn27usPnqYVU5NMDFnV6wNQuNa8+4g77Ad0HMw6jFsIHr9RIsPGv0qFeCTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6maOKrqM/5zelpCIBbqAe1+7f/H+DKscxFVDAH6jnog=;
	b=ML/mArGMAuyTo85oW/EkY+bwSHZxstNDP2W5nxFg08WSvWeGAnh8AduaFdUaLUNRRFT5
	 dl82YNlo1N05KVA0uLe3TxlW5rKIqwVYS89V62CQPs7xFR+EbpEVNKnbHjK8trL3PVOfy
	 aGp3/tGXZW5RCSm1CqMx8RvXS0X4eJjmmZjFwi4t++56c8mHD/9Qg1RqcltqzHDglH9Im
	 zKBw3DKDFlzG8lGY4jq8EeaKugOHjicYUR3CQxB0qDmYu0NriL73ghLaA2cUmRbo6mbcw
	 QUHDx7lrZ7L1aIwkzZB7ZWGMA5cY0aLyiwwhVbqspPXcL/CZtHKXrSDNfwn29ObNg9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA3581F00A2E;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823668;
	bh=6maOKrqM/5zelpCIBbqAe1+7f/H+DKscxFVDAH6jnog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E4PB6J5utktTXFgKJj4bYH+brLKlOR53KHy4KiKey1NqpZI4n2TRKY3j1sgvZ6xKD
	 l8vYgMmZ/Gu9K4tpRDi+SJU78SlP4y3A5JWVlZn7EyZBesTMmePLPN/mA2PYv2uHz8
	 SSOJLiCdFvpi0on6FxHuLV0EyDL0P1W/Ys5f9oj1nHDpJgY4kFw1Dw1QyxgSlZQ2W6
	 9EpHv/6ckUE/zI4PgTDD7T3JY+E/UKmnmJtfBf1LznVRUoweDPcvG1VBz0+XA0m8oo
	 WcZXQgGmOHtjHXzP7A81EeLsxkf802qQJN+26dhGc+KZ1BkImP+hiX94VMBjmYqhjX
	 tJEAlb785davw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A86451989;
	Wed,  9 Dec 2026 13:41:04 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:41:03 +0000
Subject: [PATCH 20/25] libceph: support one-shot requests to a given shard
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-20-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=6503;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=ggnJpEUJychAHxanUQ4tCohIS+Ve6eAbRIDivGNQGlg=;
 b=iT2yOCKeWrz3PHSnVXMJVbFTEB5Va3lGqnHu0P0Q1ooqU557z8lEhBCArZMMLMdrkV174sJPY
 bU9DyNxZagPB27atzwc8zVVh2WDnlVtGw0asGQzHRX8aKz/FjJwskar
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

The sub-reads of an EC split read each go to a given shard and must not
be retried elsewhere: if the shard has no OSD, its PG changes or its OSD
fails the read with -EAGAIN, the split read gives up and reads from the
primary instead.  Let CEPH_OSD_FLAG_FORCE_OSD send a request to shard
r_t.ec_forced_shard, and CEPH_OSD_FLAG_FAIL_ON_EAGAIN complete it with
-EAGAIN in those cases rather than retry it, as Objecter does.  Such a
request keeps CEPH_OSD_FLAG_EC_DIRECT_READ when its PG changes.

A read that is planned for one shard is good only where it was planned:
r_t.ec_forced_osd and r_t.ec_forced_pool name the OSD and the pool that
the shard was chosen in, and calc_target() leaves the request homeless,
to fail with -EAGAIN, unless that OSD still has that shard in that
pool.  A redirect fails it with -EAGAIN as well.  For the redirect of a
pool migration that is what Objecter does, and the migration watermark
is left alone: the primary's redirect of the retry moves it.  Other
redirects, which Objecter follows, don't reach such a read: tiers allow
no reads from shards.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  3 +++
 net/ceph/osd_client.c           | 56 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 3 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index eb7183c36d3c..26bbb6fb192f 100644
--- a/include/linux/ceph/osd_client.h
+++ b/include/linux/ceph/osd_client.h
@@ -236,6 +236,9 @@ struct ceph_osd_request_target {
 	bool used_replica;
 	u64 ec_read_off;                   /* the read of a 1-op request */
 	u64 ec_read_len;                   /* ditto */
+	int ec_forced_shard;               /* for CEPH_OSD_FLAG_FORCE_OSD */
+	int ec_forced_osd;                 /* ditto: the OSD it was on */
+	s64 ec_forced_pool;                /* ditto: the pool it was in */
 	bool paused;
 
 	u32 epoch;
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 3125c6069dda..b9a942b4d67c 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -467,6 +467,9 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->used_replica = src->used_replica;
 	dest->ec_read_off = src->ec_read_off;
 	dest->ec_read_len = src->ec_read_len;
+	dest->ec_forced_shard = src->ec_forced_shard;
+	dest->ec_forced_osd = src->ec_forced_osd;
+	dest->ec_forced_pool = src->ec_forced_pool;
 	dest->paused = src->paused;
 
 	dest->epoch = src->epoch;
@@ -1878,7 +1881,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* OSDs drop direct and replica reads sent in an earlier interval */
 	if ((any_change || t->used_replica ||
-	     (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)) &&
+	     (t->flags & (CEPH_OSD_FLAG_EC_DIRECT_READ |
+			  CEPH_OSD_FLAG_FORCE_OSD))) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,
@@ -1937,7 +1941,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		/* a direct read whose PG changed goes to the primary */
-		if (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)
+		if ((t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ) &&
+		    !(t->flags & CEPH_OSD_FLAG_FORCE_OSD))
 			t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
 				      CEPH_OSD_FLAG_LOCALIZE_READS |
 				      CEPH_OSD_FLAG_EC_DIRECT_READ);
@@ -1956,6 +1961,24 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			}
 			t->osd = acting.osds[pos];
 			t->used_replica = pos > 0;
+		} else if (t->flags & CEPH_OSD_FLAG_FORCE_OSD) {
+			int shard = t->ec_forced_shard;
+
+			/*
+			 * That shard only, and only where the read was
+			 * planned for it, as in Objecter: homeless, to
+			 * be failed with -EAGAIN, if the object is in
+			 * another pool by now or the shard is on
+			 * another OSD.
+			 */
+			if (pi->id == t->ec_forced_pool &&
+			    shard < acting.size &&
+			    acting.osds[shard] == t->ec_forced_osd)
+				t->osd = acting.osds[shard];
+			else
+				t->osd = CEPH_HOMELESS_OSD;
+			t->spgid.shard = shard;
+			t->used_replica = true;
 		} else {
 			int shard = ec_direct_read_shard(t, pi, &acting);
 
@@ -2761,6 +2784,9 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 		}
 	} else if (!osd_homeless(osd)) {
 		need_send = true;
+	} else if (req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN) {
+		dout("req %p fail_on_eagain homeless\n", req);
+		err = -EAGAIN;
 	} else {
 		maybe_request_map(osdc);
 	}
@@ -4363,6 +4389,20 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		WARN_ON(1); /* MOSDOpReply v4 is assumed */
 	}
 
+	if ((req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN) &&
+	    (m.redirect.migration_wm || !ceph_oloc_empty(&m.redirect.oloc))) {
+		/*
+		 * A read that was planned for one shard isn't sent
+		 * anywhere else: it fails with -EAGAIN, as in Objecter.
+		 * The watermark of a pool migration is left alone, the
+		 * primary's redirect of the retry moves it on.
+		 */
+		dout("req %p tid %llu redirect, fail_on_eagain\n", req,
+		     req->r_tid);
+		complete_request(req, -EAGAIN);
+		goto out_unlock_session;
+	}
+
 	if (m.redirect.migration_wm) {
 		struct ceph_pg pgid = m.pgid; /* struct */
 		struct migration_wm *mw;
@@ -4406,7 +4446,8 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		goto out_unlock_osdc;
 	}
 
-	if (m.result == -EAGAIN) {
+	if (m.result == -EAGAIN &&
+	    !(req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN)) {
 		dout("req %p tid %llu EAGAIN\n", req, req->r_tid);
 		unlink_request(osd, req);
 		mutex_unlock(&osd->lock);
@@ -4593,10 +4634,19 @@ static void scan_requests(struct ceph_osd *osd,
 			fallthrough;
 		case CALC_TARGET_NEED_RESEND:
 			cancel_map_check(req);
+			if (req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN) {
+				complete_request(req, -EAGAIN);
+				break;
+			}
 			unlink_request(osd, req);
 			insert_request(need_resend, req);
 			break;
 		case CALC_TARGET_POOL_DNE:
+			if (req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN) {
+				cancel_map_check(req);
+				complete_request(req, -EAGAIN);
+				break;
+			}
 			check_pool_dne(req);
 			break;
 		}

-- 
Git-155)


