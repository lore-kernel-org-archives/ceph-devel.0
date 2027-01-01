Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827599;
	b=zRJTuz6h8jOkPvcqsv1cDEng5lIez8qa1/5Tyl0YhQ85fEJFttoPrpYgHufgyYQEUmoP
	 L1lz5z8sc0fZdvUmhj7Cab5iZWK2JW3aVOfnSM04JC9gtMZamzcpm0geRIFWZ90gQg54+
	 yf7y8JDegHBs7XCvM5j5+y77I/n/wtQbY3owTROmuMDrwqCfAmIMaf0wl4CPWb8pbQK5v
	 81rhZcLTcBB4WsFKavknQFjKmynTL5YEgsSDWIbU19Wvp8/bOrHCRJVKAlRuoay62Z7cV
	 m54ZohQNDeKnczvYWsj72Ff26pIfDBx/W3pjES61sdJIxlo8/RUlc3G+LQ3JcEDZTdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uScgrvc07V+GSiGU8lSBDbZ+z9/F6g3EqytiFHAL+30=;
	b=RotgtURsh5Pa7osknt9TbDV0YjYTRllyw7m2Q4oDogVpSr+fat/LomSOPQ2h5E3lKkrY
	 d4cXcMw7irNavnjinI6baoZdK4b7s4C4J7yBx/9XDRNVuOEkyHPov/tVcpjXkiKVnUOn1
	 DOIiJ4ea9HSbNJqBZX/yivP9UXAHfw351X1ruJ7qV2TMUZ8IDfo0qGfteyZLrTF4MLtBr
	 qd3J7DQY8X8oN16doZkYMzlxlQz5jJyo31W0TbETN+S0sp3gLeKT3o3Uj1MZV+F7jwUfQ
	 2eyzgYH0nXMOBlWBdXpwMHBnAnqxaa46A9iHgPQ7lJXQz273BPOoXKdv8FrpHeOuKnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCxi9+qs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF7360A3837;
	Fri,  1 Jan 2027 18:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCxi9+qs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827599;
	b=zzgIt60TlIEiEGHif1k9bKTEJEcZJNgQWUDyR2UwHPHpzvRMUPuIbZo2Yu5QFkuLEZN7
	 P6qT8AZYUdXitNTMGpMO4ql1iiclEh+887jEXroNl4Yza+GmDeraOMw6byR4vsknodPeY
	 Ep6yADxX1FeoDdAHdsHm0KpHzF+8wVBN4f6oi3x99dKrJl1tezDjkIwkL4YpOlzCBTAnF
	 /9FhjZk5MlXSOE5TQ2OceQD2PARlK2ypw1LKJspdxbQivFJqetbFNLRxiEEQ/9mGApE1E
	 PPjjkUeH0CXbjPAWMO5fVnDf/Wh0cJggzSBox5ZLYESCyAcqFUF4StgfOEKHh/Y7qdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uScgrvc07V+GSiGU8lSBDbZ+z9/F6g3EqytiFHAL+30=;
	b=nQxRzsYFpKeqn1Yzy/2RF+kIMFSQXJ6vc6fktkJuy81Zf6RgqExuIBmc6/ZoIFLkikiy
	 KeCAiuvNgK8FRXdoA91uNnwLM0/eRhanLM65i9BeB8etUb0G8uKoVxhXtusHDbngPXI1p
	 Hjb/HLnbbUn5klF50WT1vdhOOhC9CPCdqemKtZEzAYIeI8RCJ5uVvhU0Mzbr5+anrO11E
	 J7NzG0SgIQtk7hEV83QeDIv+ljLCGaIq1upzriYSCq4gjgWRxjTsNWK0OX9149sS/GfRs
	 g/CsqUzd1afo398ac74gQnjhZ0vqdzjINkPWn79nyd5SlPwfp9LUzk+oyOoe9Vqg2gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19CAD1F000D3;
	Fri,  1 Jan 2027 18:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827599;
	bh=uScgrvc07V+GSiGU8lSBDbZ+z9/F6g3EqytiFHAL+30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KCxi9+qsasq4KbO0fpXnMHqf+IRTbkREJKYDEU8f4mfN2SLcMsKEuTO6lU7aoCokq
	 R//ideKP8BsWS4Tbfx411Isv5aLV8T07oAvcZsUeiMoW5svlCJ6f4gMH94WBuOyf/2
	 x6K9PvHhqph6kkhCBgynS9fjBzaD18Ddlk4b8kErqBYh5WbGcL1UBPspcQTkguwJXa
	 G4+fDCyY9inwxfsBBpChb/YG84H8aAcROUI9T3NwR5sQfO2FhgEw1fHSTOxua2JpOW
	 UxeH7h3FJ93w6MKd5DP3jRu6fJKerGBThMp2iQqbLOFf1m1cWB0PpCiBoYp0iAj0rs
	 DixNJZGtYwr2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BE3E55158;
	Fri,  1 Jan 2027 18:19:56 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:47 +0000
Subject: [PATCH v4 20/30] libceph: support one-shot requests to a given
 shard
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-20-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=6670;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=oIhk9t1ZltC1PAgUiIR/ySsATgyltfSk4UZ2DUOD5AE=;
 b=3MejUiSVGQ9E/U5Ll1ZwogpHYTfPL9OFdy1u7M12G7xvLz5IoQgE2ZPvorzfV9EfYsDuuwmng
 53zE4X3dACOB24LwGEQmKyFOQWbosFtzZZ72O6luij14zv1k6KmEU+6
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osd_client.h |  3 +++
 net/ceph/osd_client.c           | 56 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 3 deletions(-)

diff --git a/include/linux/ceph/osd_client.h b/include/linux/ceph/osd_client.h
index 9a732f8ba0a6..28fe377935b3 100644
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
 	s64 ask_pool;                      /* see calc_migration_target() */
 
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index fffaa7fee8b4..5c1b317cea15 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -469,6 +469,9 @@ static void target_copy(struct ceph_osd_request_target *dest,
 	dest->used_replica = src->used_replica;
 	dest->ec_read_off = src->ec_read_off;
 	dest->ec_read_len = src->ec_read_len;
+	dest->ec_forced_shard = src->ec_forced_shard;
+	dest->ec_forced_osd = src->ec_forced_osd;
+	dest->ec_forced_pool = src->ec_forced_pool;
 	dest->paused = src->paused;
 	dest->ask_pool = src->ask_pool;
 
@@ -1963,7 +1966,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
 	/* OSDs drop direct and replica reads sent in an earlier interval */
 	if ((any_change || t->used_replica ||
-	     (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)) &&
+	     (t->flags & (CEPH_OSD_FLAG_EC_DIRECT_READ |
+			  CEPH_OSD_FLAG_FORCE_OSD))) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,
@@ -2025,7 +2029,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		t->peering_crush = pi->peering_crush; /* struct */
 
 		/* a direct read whose PG changed goes to the primary */
-		if (t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ)
+		if ((t->flags & CEPH_OSD_FLAG_EC_DIRECT_READ) &&
+		    !(t->flags & CEPH_OSD_FLAG_FORCE_OSD))
 			t->flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
 				      CEPH_OSD_FLAG_LOCALIZE_READS |
 				      CEPH_OSD_FLAG_EC_DIRECT_READ);
@@ -2044,6 +2049,24 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			}
 			t->osd = acting.osds[pos];
 			t->used_replica = t->osd != acting.primary;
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
 
@@ -2949,6 +2972,9 @@ static void __submit_request(struct ceph_osd_request *req, bool wrlocked)
 		}
 	} else if (!osd_homeless(osd)) {
 		need_send = true;
+	} else if (req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN) {
+		dout("req %p fail_on_eagain homeless\n", req);
+		err = -EAGAIN;
 	} else {
 		maybe_request_map(osdc);
 	}
@@ -4597,6 +4623,20 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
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
@@ -4640,7 +4680,8 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		goto out_unlock_osdc;
 	}
 
-	if (m.result == -EAGAIN) {
+	if (m.result == -EAGAIN &&
+	    !(req->r_flags & CEPH_OSD_FLAG_FAIL_ON_EAGAIN)) {
 		dout("req %p tid %llu EAGAIN\n", req, req->r_tid);
 		unlink_request(osd, req);
 		mutex_unlock(&osd->lock);
@@ -4856,10 +4897,19 @@ static void scan_requests(struct ceph_osd *osd,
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


