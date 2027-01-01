Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827594;
	b=5adMi2ZSRLNcYjOFqQChLomWh2kW6EK19ns5Dyq7pRH9qRE6tkwcEzjE7BCIwU8BD+7z
	 MNyJdTIHcjYfF61Gpz+Cv/QOFkvgTaGsoA60uBRDY0/4LHSEdl+iGEiJs0jmwMHyhZlHn
	 XCiedKEH2hq9+unegWOYRgPQcecxpnYAwuuaK53acSGUkiPNiKll0PMzW7s/nXyDPe7BJ
	 7+R4ONYd0x2e6lfOLEG6MiobICazon+HRXc+C6xlmJU38uu66wLnL1KFutML6YJM1OBU5
	 mm7RxcBAQIxoCpn/twYK51/q7x8k5TMbo/oPIIY6I8eEEhNjBNUcGNkf4pNbbYyA3vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827594;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1XeWD7Js9u3MPkzaKEXVk365dNbDwB0oPTIKBF1SNcM=;
	b=dk4lOUL50El0DFMtyipwXo2BEZGB7yNzc6OUfssk/4kTNxErZdg5HvbV7OvR2JDlgxFx
	 pV20YT5oqVyR4NlbM5t4ylktI8dZ69uHZ9OGvJ0Kwsmjk1CGWVFrC+AarJhk/li4W8UUi
	 Nla+igkfCNlKvY979mFzOoSNmlrhlO/Qn5hRfjcIZ2m00RIwMQE5bBYi+377ZELnkl5Ko
	 +IQGJlpzuD2EkKL8E2jV4gp4MV9+6LUe5QjCqLb+rC3f9v02wWeiwvT4NEtd9xpOnXMZe
	 COaA/BN9t8082cCheNx1mPruJam73tf9Gx6zBBb2kN6J1ba6z4heMDD5bZhdbIRiV+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJSmXwHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29E7606A687;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJSmXwHi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827594;
	b=lCPqB6Pt10HfBjk1fVu6t0E6tZDWy49gFrvMn/I+GbB8TMU154yOKQGBl8HESVgdrjJj
	 z+0RyjTpRo6kedFH1cBUhZfMPY48IEVlKGtpJUl2LiwPus0t2HWjQDcTPueF9ymAZSiSx
	 6ZSAHPMFcqv6CuG2u1kqvM4BFTqTj9OabgMWrmCa+9Hv5iZKKeICPQzYFRIuVd/6cmKC/
	 3gEP1WqyJnYTSDGiFdMxQ1OF3g9ryxxIv0FXF2krOSbVpJBHzXNPVTRAu2+Ld6fsD+guM
	 7CRW1N1KTqVIyZ7yZs8xO43s9AjWvUtraw9zGCJIINKB2p8mm5v1zRfYUClTEGzgpNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827594;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1XeWD7Js9u3MPkzaKEXVk365dNbDwB0oPTIKBF1SNcM=;
	b=lJTMtlr41Lziw6O7pDwF+/kzlii2OJIljepBj7rNkOq2kFL0szkHgGVVFWtIArP8h+DZ
	 53fBXTsVrkWdtcXdh5a7mEUlSArtWRghCr2xs7lnc4E0MVY1NXpH/0HSMaiswiwREnTrh
	 4T/JHy6MXqTzgU3ihxkM4NXX1Q6N1FGatQzd02tyINH4ct5dZyoqVLarIvduA5SyzC7gD
	 Rr61XGPfwCnOdbBCMY1+n9JYQ4u6MD7LXrydPCfa1ReZ2vK51XSsQx4K20ciD4lPTVw7P
	 fL2Yiozylv9i3vlfhSlbaagYU3cDknID12y5fKSgD7GAF4wjVhD/C4AdjqgesuR6eEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0487D1F000D3;
	Fri,  1 Jan 2027 18:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827594;
	bh=1XeWD7Js9u3MPkzaKEXVk365dNbDwB0oPTIKBF1SNcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KJSmXwHi+26Ilosr8fpu/+/92w1bwo6zuTbO12oxbjiBFvyWGivv92x9ZwgXc0Puv
	 4doMVJWVf57O+K3JeNCILXv6Oczd+CMYszf9Cmbk5fzCCmMAk2OZeGvUojGerVnXfW
	 MrCsHWRoVgR8L10JUrYpPs05yYUxPqjQARnZqDNIyGMW83msnyWJ8Ybqp3MsEePVEp
	 Kg6+OkAdOLCY32q+HEara8wG0v4LInbL+QHaMQ+6nXNTNrEW7ftZsFGuf92qY4OfCt
	 gTjpxhHiHaaWHSxvvdv+KeKwSQ89Pqn3hv+MeTwiFtCvYyth9GB+wNqOIQs7HOa62A
	 G7D/ALhjay7Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C7AE55135;
	Fri,  1 Jan 2027 18:19:53 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:36 +0000
Subject: [PATCH v4 09/30] libceph: undo the primary-first pg_temp order of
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-9-21712ffd582b@uk.ibm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827587; l=4438;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=3aIxV5/+PRUYyoiKdBJXJIIrKRdMV8xXODTen7+YtmQ=;
 b=ntdp1aIKBZuPJDCx08bSCIEblQexh+MOMjsdQog9v1FOT+AlsXVX/YFLI0zoIzRhd7xu/ihDA
 u5ub78MHMraBr+vC+0S/hPcLVWsUpdcmyRnkUJKCpgpsuev6cFkR/Rf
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
index d6df3873821d..05fb221f7144 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -3087,6 +3087,27 @@ static void apply_primary_affinity(struct ceph_osdmap *osdmap,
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
@@ -3126,6 +3147,20 @@ static void get_temp_osds(struct ceph_osdmap *osdmap,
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
@@ -3175,6 +3210,9 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
 {
 	struct ceph_pg pgid;
 	struct ceph_osds up, acting;
+	struct ceph_pg_mapping *pg;
+	bool primaryfirst;
+	int shard = -1;
 	int i;
 
 	WARN_ON(pi->id != raw_pgid->pool);
@@ -3187,15 +3225,29 @@ bool ceph_pg_to_primary_shard(struct ceph_osdmap *osdmap,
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


