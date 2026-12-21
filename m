Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871086;
	b=ZOIg/epzNiWv8umyXn3Mo1d+DOc/7j0wYRyxLdWDc0I6MBQG+084OHxE9NZBp7A9vQeQ
	 TgQCh/L7HaV8A1blHmCrKT78BtVJwzSgtqVRhJ09l06w9Y/VXUNSlo0rpkvxyyx2d2ZvJ
	 Kxw1MsJMgwSUlSeZqsT3FdGvrOhpV1o/fXt65W7XjlxExbO4x/Bgwaa/SsXrK27zm6Q1Z
	 Du1rp9uVNNzuKo70PcrPOobHRWvDJJJDmudiK3hUhYVFtaeB2ru5ZljoLORGrn0Ti6Ook
	 WbZo/lxmpvvi98c8Eh0QMha/QBhK5hL933fBq3u2+u/7EMs5VoUzi+ivT7psl/YIXUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S8Im80x5QA1RsJyowHWC9lnYug8gRw7oApFJCxbBQ3A=;
	b=yTtF65bix/DPK39/TPxZqmE1sF6Mo7S060brdEIlBYEKitr01JMV5XaL43U6tDGzIT4W
	 TsPk8Qp2JHmpJqP2dpFMjrEGJ7TVHKDuQHAlntGNmhKLE4m+VfHf4tKwAJLbk2GxIaq2I
	 dlzOg28+jXyRql+thaTrA1+jhzKQTvLJathrn8Tf3aK83gTiSGfeeru7AvGxRCS87NW+m
	 eyeIDrcwVb9a+Ji7pPkkcLoSHJn6W6Vc0xQ9KnEp+qhOBdFsZOB5WMHZmQXCQNi+loLks
	 z5+NSQOtT+Mrwp1kvoOw2FRQyrBoWUJEptjjg7/LrpqbqKBQGW2Ojx6hfX0dFuPW6zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3qUjUVZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF1160A2635;
	Mon, 21 Dec 2026 16:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3qUjUVZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871086;
	b=fSKxeAfGVtYQoyKRppWUAnORTLMF0A5U6ipzp+aJbka4j/6Q5RpYS7XukP67DdvazcNH
	 TKsR9d2Ns1bSKPJw8UZNU9I502awyqNaGHfRUatMJfCJVTWYehk+LfiII47iSe10Dr8U1
	 j+z6VL69qNq/E5c6vJwVglT08bdhEHucnOD906Psn2whNjVfaQ2yDLMBBcR9QpHTNbVCC
	 FyUXEX6W94vqsWNhMYfghVUO7NRXdUbehGMFi+YuNkXHJjndePL22aCis+kd4dBNs6YBc
	 jCR3U59WdHXfEjqDKU/O0cFGxMdj31v0XzW3nSOWQQX84DtSiEW4Akcv2rP9Xs+vNMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S8Im80x5QA1RsJyowHWC9lnYug8gRw7oApFJCxbBQ3A=;
	b=BexM5a5q2mwZs57+RFkqDeOhaatI3LDFV5FYOiDiUFve3DsoDMajjlxXuTO4IMvzeHYg
	 KuMT12kBAMFKAfUXUN2GN3Y489xZuKyYkQPOVRzDulV6HQLOUsCz7koHJWeGDhbsziOJr
	 vbVzH0D7pkYF6V/f/Y+XwkQy9u5t+48SUFOz2+sbx20OirLM1EE0sYRtBy1ttpDdEfEry
	 H1AMfJ0klOMQVKaxnonLz2ngN1uHgKDr4spwGBO2XT7zFaDZazdk8GhDHil/QW4hnnkpk
	 VrbAn9cpPnzXijy4U0sIq6jS35r0pOG8kQob/LbOomrrrq63qhupUliTI1Qgh6r1/kA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD0921F000DD;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871086;
	bh=S8Im80x5QA1RsJyowHWC9lnYug8gRw7oApFJCxbBQ3A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S3qUjUVZGHVeur+b07Gm6K/6LR7eXTgzYxxkbwGlvlHV+tRXLws1akX2DuEgwysqX
	 RXru6p9fKbhRSND8MWI88i1kU5AX4lymCA0I8xjU77W3aeD5jWu3HAnTRulblQcTxt
	 odmATHzLRAFaXQSFnU995avx180+0KISZ61jYQirONo9ipemwbdjT+mmvXJXycV6aJ
	 34XS0eC4ODZ1kqm1DkGg3YhlQyaweKkNwZQXXsGQO1FGLsMms7OFlIKqcL/YamkVju
	 4ayGUmdyo9O+NPprFQLd9jOa/7tDkXWafP1r/xOu8uyQKdZTNsUKBvWUjqRxHXsWvS
	 wtoMCvIJteQmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25E2C56366;
	Mon, 21 Dec 2026 16:38:02 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:07 +0000
Subject: [PATCH v2 09/30] libceph: undo the primary-first pg_temp order of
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
Message-Id: <20261221-libceph-ec-direct-reads-pool-migration-v2-9-4de0cb4bf3e1@uk.ibm.com>
References: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
In-Reply-To: <20261221-libceph-ec-direct-reads-pool-migration-v2-0-4de0cb4bf3e1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871076; l=4394;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=/nCdnnUa/J3Xf2pjnHoDodYjnqwvpe+0Cq91mN+qzvo=;
 b=31AImxZ8ER7RP5Rh7agwa1NhlneOvrzcKUdaIqcBevCm0AJ+z9RO9EzfqJCneaMrVa2qH1tSb
 CDoPS5L2xZSCK83qDZjx6FpuTiCrjAGE7C4Iy780fizBUfqOytsM6Ou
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


