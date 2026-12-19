Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797670539;
	b=zMa6uy69NEKkMVReu/H0VPDvxbZOpssE0ZHc7LhyWw38f0SX/eFM6EoP0YaXlCT/P7US
	 2pwuddfa6EcwPJktNKg4aBGV7QoKXwteCxMhayXx4FyaBGxhCoN6eD3rlEZ1/RKWeaoYB
	 iVoN1XMh/KfeR8b2QbqlfCkPdUszvdtVclO4AMdiSWdUdgZRkM8Mli0o/McLPiIfGBQw2
	 jtVSF4Szt/yFveD74XVKfsQSJyDLJWbnG3vj2DzBVRmZ5N9AIx2t+FM0nNaRIJ85ru2LK
	 tvAdvOUTZafW6JF+bL0DWjV1DDByZP9XLx5Z8vopr3QFgAT2AHmKR6IiK1j2xV/NGyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eByU1S/+qHiNHcHelsYvNULjFIvPaTpBAfa+qLb+hE8=;
	b=zyFYy0cL76sHK6gcmd/FJYT6FaIyQQ3Pr5Uhbz2JX7WpqMO5dUHmIUoehE7ks1UrJJ0k
	 ZRO15lMek04Xw3K1YdRTOyX9k/v3ZZWSEJBn1pyr1gxxpxlWRVQ83MDohAlniZtLGwnyK
	 zk0P11TmiGbHmMrhDPwTrAmbGg3EecSO3vwVlhGKHVxIfBeIAH1TZnLZm1UEQ416J02zp
	 0PRlC4mf0uEC8xzIE0zX5wHU6ep9hUNqKwOxy79iYyu+HWev+RCB9dEayRdz4/DPNFeBq
	 p+BosVyYJSPnieH+VXk/CjHN9065pN/Rg+Cq51/fvo8zcLdnkw/HJVQU3wWTyPF6WXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzZk3Omz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC345606A336;
	Sat, 19 Dec 2026 08:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzZk3Omz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797670539;
	b=FkxERjXjtoQind82imZFgCHXzHe2tYeTyxt6FD02Kc7I35U2klJ4n+9Ju/3BIp+5FTtk
	 V3vLO9A1/THp4SpuY2qgtbBDs+lqF7Qv4FqkRDUsTFGRqcUuEJN1GRlihTClxIOaKgsKC
	 G8OQ+IqUyUlC4Qgp3qR6CbI1jYBl2OJkjhaZgvB9FgLZayaaNBFa2Qf1uhH71bxi04fkl
	 uC1d1lEOxKKezYmd7wyJvZtvE8ljOzNoF2RoZtaYCbK2+B43uksMWGkbt+v0rlreWEidM
	 y+dQLjUGa/p97/Yi7fzHPYMK2cukmqmL5xy9H8niCjz079NQ2qoKnVqDA+RXVrSBhPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797670539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eByU1S/+qHiNHcHelsYvNULjFIvPaTpBAfa+qLb+hE8=;
	b=uLOYgw0GKq/Q7MNG1C4kw5haKypgcK5SU0SaELXxw8BEiDTiBkR7l4TUKl0pRqiIoWMb
	 ZG0aENX8qvR5wrhXfBB2+2A8IY4Cf6LJRW+0pBYgD/T7rxa8HwYgjUQPBPfScHA1dpRPP
	 QcWTMYDkuEsXT8bPk3pXEf7ErMPn2SUzG59wUaSMEFZ6animI8xpsDwYQoU6MRTI+UZ9T
	 v0JLUaocLSRAUOkVJIR9qiMUUxV4dgwN4Nh8Owdv7S8r10E10r8oXwJnMUdXdRbmq3Tvx
	 mvHVSX+RLVrsX+y/EL2U0k+tg4eFtsYiBVqfNqLKB0FjdjuUwx8BKBM9UqBFMnlWNAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A84D1F000DB;
	Sat, 19 Dec 2026 08:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797670539;
	bh=eByU1S/+qHiNHcHelsYvNULjFIvPaTpBAfa+qLb+hE8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bzZk3Omzd5BpM+D1YKJMWLTslBQBUqFwL00xqwDeH6NJFbIIT/QjIr785C9bmo/1z
	 OKMrHqf6SAae4E57bt0p0LH5LBehhRsOOa1/z5xrFC8FBF3ozolvUXTTTMMqvbght/
	 mZxH7SVMAnQlr8AduugnYYCA4W3J45NexW1kipTI5p7uRzJo3PzVEEPWlkbHMW9j6Y
	 2lCJyIsc7u14DcpER6EKReMBMzM7gCr1lgCtoAzGalKtk9wMlBjmUal+nVoBS5wZgG
	 0R7YkVSOsR4eVV7TdmOGqtxMzPmRNMMubAo+C/77AZMoraqkdiNxC53/oWMmG15/Bj
	 CYMzIMLTQAV+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24B0E55786;
	Sat, 19 Dec 2026 08:55:38 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 19 Dec 2026 09:55:12 +0100
Subject: [PATCH v5 2/5] libceph: don't leave the OSD arrays half resized on
 -ENOMEM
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
Message-Id: <20261219-b4-libceph-upmap-primary-v5-2-91a551b848f8@clyso.com>
References: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
In-Reply-To: <20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797670534; l=2797;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=0PKnnO7Lshchcw84bkmpCdgVPXKQzVRteAbZJLFqZRU=;
 b=cFnatmclUUsQx5H1NuvaVb2vBhJdHo8x4HSlAIygMuGxVANGWuDRd8QjJjHCqgJhIK0ciuTKk
 EPIi+pciVcrA4kwNQbewOu6UalgSoISOacNhIxeNHhHe2NxLI4fdm6S
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

osdmap_set_max_osd() replaces osd_state, osd_weight and osd_addr with
arrays of the new size before it allocates the new
osd_primary_affinity.  If that allocation fails, it returns -ENOMEM
with max_osd unchanged, so after a decrease of max_osd the three
arrays are smaller than max_osd says, while the affinity array keeps
the old size.  Everything that checks an OSD id against max_osd then
reads and writes past the end of them, starting with
ceph_pg_to_up_acting_osds() for every request, and the map is left
like that until it is replaced.

Allocate all four arrays before changing the map, so that a failure
leaves it as it was.

Tested by failing the affinity allocation in a "ceph osd setmaxosd 5"
incremental on a map with max_osd 10 and a primary affinity set:
before, osd_state was left with 5 entries while max_osd stayed 10;
after, all arrays keep their 10 entries until the full map replaces
the map.

Fixes: 2cfa34f2d67a ("libceph: primary_affinity infrastructure")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osdmap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/net/ceph/osdmap.c b/net/ceph/osdmap.c
index c2ff58da615d..21990b16e76e 100644
--- a/net/ceph/osdmap.c
+++ b/net/ceph/osdmap.c
@@ -1269,6 +1269,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	u32 *state;
 	u32 *weight;
 	struct ceph_entity_addr *addr;
+	u32 *affinity = NULL;
 	u32 to_copy;
 	int i;
 
@@ -1276,13 +1277,22 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 	if (max == map->max_osd)
 		return 0;
 
+	/*
+	 * Allocate everything first: the arrays must not be left with
+	 * different sizes, nor smaller than max_osd.
+	 */
 	state = kvmalloc(array_size(max, sizeof(*state)), GFP_NOFS);
 	weight = kvmalloc(array_size(max, sizeof(*weight)), GFP_NOFS);
 	addr = kvmalloc(array_size(max, sizeof(*addr)), GFP_NOFS);
-	if (!state || !weight || !addr) {
+	if (map->osd_primary_affinity)
+		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
+				    GFP_NOFS);
+	if (!state || !weight || !addr ||
+	    (map->osd_primary_affinity && !affinity)) {
 		kvfree(state);
 		kvfree(weight);
 		kvfree(addr);
+		kvfree(affinity);
 		return -ENOMEM;
 	}
 
@@ -1305,14 +1315,7 @@ static int osdmap_set_max_osd(struct ceph_osdmap *map, u32 max)
 		memset(map->osd_addr + i, 0, sizeof(*map->osd_addr));
 	}
 
-	if (map->osd_primary_affinity) {
-		u32 *affinity;
-
-		affinity = kvmalloc(array_size(max, sizeof(*affinity)),
-					 GFP_NOFS);
-		if (!affinity)
-			return -ENOMEM;
-
+	if (affinity) {
 		memcpy(affinity, map->osd_primary_affinity,
 		       to_copy * sizeof(*affinity));
 		kvfree(map->osd_primary_affinity);

-- 
2.53.0


