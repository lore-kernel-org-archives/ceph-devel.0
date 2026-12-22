Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955794;
	b=Pvu5ceTgc1RE3kVQOk6m7ehcn7iNR5Ef+/JsszkB0Ql+0Sp88d7jMVpgGUVD0BmHQcFy
	 /YRqYVqFaYvc1YITy2s3MKCSn2Z+8MsU7866/pqL0URq5TVI1yvViMi05uP+6h1vLVoYv
	 zFiK4fq+96vS3YZUJlxosKJ04yX725YAYt3eBuLGCk1/BLuZf0UoyWqAXeyIUffwDu7TO
	 GXQxjUkNzd+zsGxLeRj0FYd1DVMJUHC+o/RHJUSC8lHQT6zmF2z5+Hqa6gNWfc0U1p4S5
	 QXFfnQrNkHyM5X3kGk3CFTnk4YOE4ZBCGTcI1o1w0zXV7ADBCRk4dI4lBRpYa9la7Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8t+GfSji266tGqfUkWpzdo2FNhnw+RWOq39Pn4mNhw=;
	b=NBgaLW3SCwyweU2CWME06K9TS7qAYrCmQ3t20jl42DyAxv5fHaqg/XWleUXnHwqL9rxi
	 Z/EqyCws9py9t1j0CtK7+0NfnTLKYzbNSCJX5aUmZGOcVx1w0AAswm3LlPdEbk6UyJ8pM
	 1zVTPrCnIsYSdTwkBuyVechclDOGEnXBpFTxlRs4r/yIr2Z6luQmQ2azI2TiFbYbn0vXH
	 ZBYNfK277M8DOdgdU0E1PFl05iGAxk3ByZ0lwLDaAa9F6JxcUvyztjMQNauBXUG6dTB5I
	 xlljwBzaoXsi6z5xpZDhLWS1mn+hVKvzQOqHuYEA6bYX6N6yUQIzxp8uIfadMkdsECA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzC3aItz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70548606A6A9;
	Tue, 22 Dec 2026 16:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzC3aItz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955794;
	b=rAj4aTvw/hGGuiJOFiqJADjpeXkGXPZdApP954f7FMsfTTZ7kKGlIMG4JRvlgSYXGXDG
	 4wi5ZSu7JDwGU4r7SvG9BK16ciPi1mLsmLSIMQ15eiL9IOiVoXiIgYuQ1yXf9nKxOmkYE
	 u+aeMQg6v5XW25z5bBlHd/M13l3r7buKm5T6O/ZXBYIrTeZmc09QWxkWq5mP3Q2q8SVRC
	 FZFubGiXTSPk3MRI97VvFpBIo47N33zRZoC2KZowf9AGepOzzihmVGu00bQ1A7KuqyR2s
	 qugGqDRmPWWR1vqyKegePEwqBniW93nHMzIz+8CQsidWKj8fZfezdFO30/k598gL+jg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O8t+GfSji266tGqfUkWpzdo2FNhnw+RWOq39Pn4mNhw=;
	b=LWdQnpfHDgcAcCbgIDVeerHVKPnl3eWwKL/aPZhWJNovGC+nv4TmnsJP/fyXVDJswL5a
	 S7C2STDYQmVRUuIfcgoK7h7DmwW1cilfM6amV5QLXBfmQ2610NV0uaSR2SM4qb/kWiZlN
	 TUSI1+pnIjCFPjb1D4RFUhkzY1RQ8D7gCNQRi2NAeziw0VNoi4Fl6pXd/qrb1eWDHDnNB
	 XEjV2l17GdZoA8aJA16HsF3yMeMe+ENZc53IjSHtAxt4v3sVDeft4qxjb4LfSw/+uWbXG
	 W3XlXnzQYMarpUSVogUCWFDC+ZqEZ9gfAdn8xMk2ROfRRGSbUgIHokQyulyQBrG3dgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B17151F00AEE;
	Tue, 22 Dec 2026 16:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955794;
	bh=O8t+GfSji266tGqfUkWpzdo2FNhnw+RWOq39Pn4mNhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dzC3aItzsTGpTkHJr8PHhmJgfN+P/3hrDOtrH9kEdlLrruwHNtgGbrNN7txmajxQM
	 Wd2WJLr6QLF8RcNqUARgMBAzNu9es54lvKPTghRPAfQgTx6jnvqmJY/k7e2W9vyUVw
	 JM+qxtR9DPa5tv3KF0BlHau2YKUEhgETNEnSEua37vB9iKujC/26GJWN+9fWOyGhhC
	 trY+9UtucUMAYsZ7EIjbemt5NOM80dmsDJjZ4Bx0kdvy+2wigyNAvxoRE2fhJ19qDM
	 FvgOSGQ67wFs/XGXBEenoK09M4lhLHVYyZeby+ckV1yivXDUbPkUaHw6+3ajaEyl8/
	 cuzw4cW+sZM6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB3C456898;
	Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:10 +0000
Subject: [PATCH v3 09/30] libceph: undo the primary-first pg_temp order of
 optimized EC pools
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-9-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955783; l=4438;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=Y8nLYEvhm2qNSVZ1K0OMilNWmAZJzOaJzmuyleeluds=;
 b=ftt22kQgsM1uHxzHOQvO9DYCZRZ2fFR3se2GpKCzCnzoFUv4OOgTgKDfvvsphnbGX7i8aqjg2
 v8NO/xjKsXEDcwvzqg/pD1t2ox2PA5sEO2QYTiCGXvpzVm2/dgB4Vhf
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Since Tentacle, the monitors store the pg_temp of an optimized EC pool
with the shards that can be primary first and the non-primary shards
after them, so that the primary is picked from the former.  Put the
OSDs back in shard order once the primary is picked, and address the
primary by its first shard in that order, as Objecter does.

Otherwise, once its maps carry the non-primary shards, requests to such
PGs name the wrong shard.  The OSDs correct the shard of a client
without SERVER_TENTACLE only until the osdmap carries the current pool
format, which with ceph PR 73794 a client with OSD_STRETCH_ZONES gets:
libceph advertises that bit at the end of this series.  The epoch that
adds the format makes clients resend their requests to such pools.

Written with the help of Claude Code, an AI coding assistant.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  1 +
 net/ceph/osdmap.c           | 62 +++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 58 insertions(+), 5 deletions(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index ef7ad5ba605d..20061559b1f0 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,7 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 #define CEPH_POOL_FLAG_FULL_QUOTA	(1ULL << 10) /* pool ran out of quota,
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
+#define CEPH_POOL_FLAG_EC_OPTIMIZATIONS	(1ULL << 19) /* optimized EC */
 
 #define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
 
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index 82c5735ec57d..f625c0e5cfcd 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -3088,6 +3088,27 @@ static void apply_primary_affinity(struct ceph_osdmap *osdmap,
 	}
 }
 
+/*
+ * Optimized EC pools keep pg_temp with the shards that can be primary
+ * first and the non-primary shards after them.
+ */
+static bool is_nonprimary_shard(struct ceph_pg_pool_info *pi, int shard)
+{
+	return test_bit(shard, pi->nonprimary_shards);
+}
+
+static int num_nonprimary_shards(struct ceph_pg_pool_info *pi)
+{
+	return bitmap_weight(pi->nonprimary_shards, pi->size);
+}
+
+static bool is_primaryfirst_pg_temp(struct ceph_pg_pool_info *pi,
+				    struct ceph_pg_mapping *pg)
+{
+	return (pi->flags & CEPH_POOL_FLAG_EC_OPTIMIZATIONS) &&
+	       !ceph_can_shift_osds(pi) && pg->pg_temp.len == pi->size;
+}
+
 /*
  * Get pg_temp and primary_temp mappings for given PG.
  *
@@ -3127,6 +3148,20 @@ static void get_temp_osds(struct ceph_osdmap *osdmap,
 				break;
 			}
 		}
+
+		/* back to shard order */
+		if (is_primaryfirst_pg_temp(pi, pg)) {
+			struct ceph_osds pf = *temp;
+			int primary = 0;
+			int nonprimary = pf.size - num_nonprimary_shards(pi);
+
+			for (i = 0; i < pf.size; i++) {
+				if (is_nonprimary_shard(pi, i))
+					temp->osds[i] = pf.osds[nonprimary++];
+				else
+					temp->osds[i] = pf.osds[primary++];
+			}
+		}
 	}
 
 	/* primary_temp? (shouldn't ever be a nonexistent or down OSD) */
@@ -3176,6 +3211,9 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
 {
 	struct ceph_pg pgid;
 	struct ceph_osds up, acting;
+	struct ceph_pg_mapping *pg;
+	bool primaryfirst;
+	int shard = -1;
 	int i;
 
 	WARN_ON(pi->id != raw_pgid->pool);
@@ -3188,15 +3226,29 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
 	}
 
 	ceph_pg_to_up_acting_osds(osdmap, pi, &pgid, &up, &acting);
+
+	/*
+	 * With a primary-first pg_temp, an OSD with several shards is the
+	 * primary for its first shard that can be primary.
+	 */
+	pg = lookup_pg_mapping(&osdmap->pg_temp, &pgid);
+	primaryfirst = pg && is_primaryfirst_pg_temp(pi, pg);
 	for (i = 0; i < acting.size; i++) {
-		if (acting.osds[i] == acting.primary) {
-			spgid->pgid = pgid; /* struct */
-			spgid->shard = i;
-			return true;
+		if (acting.osds[i] != acting.primary)
+			continue;
+		if (shard < 0)
+			shard = i;
+		if (!primaryfirst || !is_nonprimary_shard(pi, i)) {
+			shard = i;
+			break;
 		}
 	}
+	if (shard < 0)
+		return false;
 
-	return false;
+	spgid->pgid = pgid; /* struct */
+	spgid->shard = shard;
+	return true;
 }
 
 /*

-- 
Git-155)


