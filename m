Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823663;
	b=aC+84ketvg6fcJhirYA0b8raX0ITmogQeqkLsO+qk6OROZ4cJ7Ql+IEPOtrlkvb327Ar
	 p4icCmQL4c3iu2+gsZEMDuMhgyutWe14KgONYZYgF9bN2Up3ql6yCOTlwT13fMiO82iY1
	 MRX9UpIRkmStPg3fC34+bVisKNaYLh46fpnzT4YXJjkb+f4moYwOWb/2r2nIXlB21MU4O
	 ShXwCNm5t3t5HQFR0DG3GK5D4/AB3jQQJDTriXzqASFvcNHumFPM67fz9PnAT/lqtlH6k
	 rTn3DIngvSzFoYtuzuMFVLum7DGAotFNDEi0VgCppq0PM5K8bCxGyZBpRURrHZnSXLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xdzzMevbsa59xzwp0wGQ64zBMh1eFBbVOv4+rp31i/c=;
	b=VCXuvV2n2hsGtAMZ2bBxNwUz2XcUJ6kn/tuHWwsfU8Jy88GnHtaNasK/UxzZVysS/S/E
	 Qg3KAQrPguG3/mPjkbbfI1Z74iMeY3Lzdp8Xk9bgMHDgj3cwovHNEOaBiRHI4HhkG/qWZ
	 0xB/Ht0zRtTXzYjUQc60oMTUSWy8CnCmUSkOX4LuyLOPhbB3FRg3FHSpFLh94TFprps2O
	 Yna7bErukYpIG1uIaAdtrJDYyVTW682T4FXW/1D+WDve28BfCMIi6Xe3zGxTfv5ZJ8a8e
	 fJCmdigR8im2SthwXW7miL63YqKO+FMfwM5oozvY84dMouUdJz5yif0tddk7oZHrMUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9wzNinK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0FE606A339;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9wzNinK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823663;
	b=GRMMF7oyN78VonrCtsxSNv7H6Hvure3Ch/Q4ti+3E4vYdEONpoMNQzG046V0dgpzaTps
	 hoQbvHObetF7iVK9qEWpspMtIb9NeUORQYLYG0z7VLNPrmGIGf9PY+qeTNWXzrXBe6PCz
	 CMCTC0pbroayaGjkbeRIRO2HcXPtzr6PVqw75GsLcFoUVt8eRrjXXWZJVHeuKxxgk4WhQ
	 PssxVRgsiF8sBVFG361weX1rX9U3Lo7dKPuKuN0X6X3KZxYM4Ht2HmEkRetUMyUR/hS3X
	 R9fZwhrAz9t43rZ/r4ktKssF7M0iFYvBKJrDlGl3aQeeNBoAmjzGC4wzDtGOoTBW6Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xdzzMevbsa59xzwp0wGQ64zBMh1eFBbVOv4+rp31i/c=;
	b=s31UZ9TwI1JUb8gHk2PR2VI6FSojlHmAmtlzUALTQG8T+Fw2gGNch92XsabQwgauZh9I
	 7O3cxtcITRappY63342GL+eKS46BLAW0aDV64+6w6c2+VCFwTHSPBnA5jifMi96hX85+s
	 gA1ywRXN224hN93JKZjVfCNps/c18gBCBDHX13+mVIdAnosiasTNhzLkdevjJA1Gbvb52
	 NQ9QuVViFrh699L20LZOU2QgmvCN/a7zK/9jpXUcCM5NC7zE6ftTzvndViPm2MhfY3j+y
	 A085A/KgvaGSrlq8a4hyJcB5flW46pPSf9UsMgqhFrZZhBRagBxcl/LYDvM0oQHe8hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C47D1F00A13;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823663;
	bh=xdzzMevbsa59xzwp0wGQ64zBMh1eFBbVOv4+rp31i/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O9wzNinKoRfEqQRQGdRh5aRyWExv0n5c9J2k7Upg2tuGDrvhZhZxY5rYthXQWZ9hd
	 fu/5o2cIinVPMJ4UCeVyr9fVOhABqgZYI4iiUt9HP01YSaKn5077i2nsqNPcBU2Fby
	 38MT22++5XI/W1I6/CDLiyq6sRfL5RNrGPstCrweinCCDdOb14DTvEQKGx4X4x5Yqf
	 eizxjhZZ0ePLnLJcXFpxlM08Y5Yn2kjzstY8fBCgSM27EZuI+FcnHoWg+aW70RfQ4w
	 vSQzXq6cvyKNkXZ2oCvjejhshe4YJCdq+l0bY58j1obJ099BiMxv0mUJq6pGJvYdEX
	 6fa6F7TgdNwlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1311751989;
	Wed,  9 Dec 2026 13:41:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:52 +0000
Subject: [PATCH 09/25] libceph: undo the primary-first pg_temp order of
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-9-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=4352;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=wnqCAzdyfr7mlhILbBJygiSyCEju4yTY9lk13JcOSQ4=;
 b=tqWn1DDvQE7o9lczi/jOCdX8g122I67OWqcR6G/UHi4dr7/mysTGwmaShJVoYnyb+AG7OCuDs
 86yj9fIYF2yA46+WOCf65J423xWWgiBG22BtTEkykCIOz2uOeGoirq0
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

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/osdmap.h |  1 +
 net/ceph/osdmap.c           | 62 +++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 58 insertions(+), 5 deletions(-)

diff --git a/include/linux/ceph/osdmap.h b/include/linux/ceph/osdmap.h
index f3fe04645f78..63c2b3ad6fa3 100644
--- a/include/linux/ceph/osdmap.h
+++ b/include/linux/ceph/osdmap.h
@@ -41,6 +41,7 @@ int ceph_spg_compare(const struct ceph_spg *lhs, const struct ceph_spg *rhs);
 #define CEPH_POOL_FLAG_FULL_QUOTA	(1ULL << 10) /* pool ran out of quota,
 							will set FULL too */
 #define CEPH_POOL_FLAG_NEARFULL		(1ULL << 11) /* pool is nearfull */
+#define CEPH_POOL_FLAG_EC_OPTIMIZATIONS	(1ULL << 19) /* optimized EC */
 
 #define CEPH_POOL_MAX_SHARDS		128 /* shard_id_set */
 
diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index d3b2e836e1f1..c93f3b6b799e 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -3055,6 +3055,27 @@ static void apply_primary_affinity(struct ceph_osdmap *osdmap,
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
@@ -3094,6 +3115,20 @@ static void get_temp_osds(struct ceph_osdmap *osdmap,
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
@@ -3143,6 +3178,9 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
 {
 	struct ceph_pg pgid;
 	struct ceph_osds up, acting;
+	struct ceph_pg_mapping *pg;
+	bool primaryfirst;
+	int shard = -1;
 	int i;
 
 	WARN_ON(pi->id != raw_pgid->pool);
@@ -3155,15 +3193,29 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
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


