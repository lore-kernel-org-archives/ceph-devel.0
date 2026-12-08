Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796705535;
	b=PPW0g+dmPvlE6Uf/YOwLUkh5xZQImdriJIzzaK0S74DEfpcTrYFSWMZMWRuD7gPLXoOr
	 Lw28GbqiaGfbBbxeJKonbz+GwUGQQp8MS9mSDI5g1kpxLGPPcAk8gCkHjg+BczH4H8K7R
	 /lqgJE/10jZL4M1kPN74sDLiimlo6OlwBHhXvgOpq94FomeKduTwY/trGacjbFAKxPWVO
	 5FKhqAuFCRkJEu7uH/viAP4tM0nDWmqtvH0pA40gu4ntHUfNfbdD8COTsKgPSam9THUbf
	 pPUzI/i/7I5Yilfpt/Sgc3SiRXh562VrAXSAy+sHMV7Uyd83Gila5Wd0lUeiJueadrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705535;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4aSS1wguC8iJcsJxrHep43R87c8QmpK+D3agr2ZxaE=;
	b=DYYi+Cur/rrMiSSrBTYZs9QRpGw9UtqOcfL6z5dPF7ax4K/dq1kaLe+KHgpMLqfUCgep
	 Id8HvQrFON+ZfeR5Z57Msk3gvbXmOlM4cqI/W7Gqo1+94d3E46nl0y2E12WC1a/3isF0E
	 wqf5gjpIuvNsAlzK0JXBbZHxTM96z4AyW3ENXO2js38CwFJYAoEn4l6K3JHjF/uyZBjNK
	 JIoPEeYJOTR6z3yFw4qfKW+AFMc2w9kYdgI3gcWSmNPprXYp+Ur4NHbUO7NgPRr8JiyIb
	 fTSAakotQjhCzJkK2dTsnWltEURpw3AKaJwRIKRJ9pKV3zblErbNQmfUp5+iF6UfHIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEH06yaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EA7606A31D;
	Tue,  8 Dec 2026 04:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEH06yaV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796705535;
	b=mHaJMFtz7UMd4boX2dTvdF3cvqvUmwK6i3Yude3AeFVkXLS9DsifDcwe2pgiolUdVnW9
	 ORfgbReOvgRqhwqN+yExd9T4rpUVSyUq8pjLVP89ET18RheaaMv36MZuqZt7BX2PqSNOy
	 XqwvT+Ms9hp/sZAhucS1Hy+Zsuks4t5bOZiCer2tY6uKOub4/TsEsPY2VkWjyVCcDgrwZ
	 pjwCTqAzV1y1zvZroiENXCzsvuGWKqxzXio0EUIeBPIuM7vFMIwAIjSFNWKrOUHTClcYn
	 6xm3eRifAKjCg+gH9KEaPvvZc8Uo3t1CxAeTAkXsNAePYJMlqj+/HAWMvGKD1CMNy9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796705535;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=b4aSS1wguC8iJcsJxrHep43R87c8QmpK+D3agr2ZxaE=;
	b=F1AI6zzO//8cZkq99bdkMn7AiOsOHE0Bm4bvN/WFPiy51Id9fRxkEv3Q9SaeysMiB+0P
	 8xWLMILsHk+2CKRX9vmLubj27PE8E/vAc6pLS5QD1j5/ToXOpjsSBM1ZDvLg9gXg6lSHQ
	 b00CnNZaZJGpFioq0xkkA78tDBvO7io6Ca5CRDO0R0izzsOFgWaM5oHJmv47oyxsstgeb
	 lBy1XsBJCgfEvwhkjYMDlXFXC6W1mwQVm6ncD5JU16/G4faRZ7rnJ/Ktf2p4vamHUvFep
	 jqodqcamOsWgHTQN39wplPRbBPxh9mtWWXofvyL6Qf1egW+zJSbrRG3FS10Ixo1zI6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 652C61F00936;
	Tue,  8 Dec 2026 04:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796705535;
	bh=b4aSS1wguC8iJcsJxrHep43R87c8QmpK+D3agr2ZxaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WEH06yaVMYWVIKS4ZzNbziVbYaQ7nsWWSuHzFZn1BmVwBgkowzADp2nuyMYvLeAed
	 8bTIab79jvWxPuYduP2D7T57iy/E7+FgykZH2M8lTsgs4+HGZ7tvA0hUf1wPQtNmIN
	 ytS4EA71ZXbA7QCu4kHPCZlYssu/B3YU3UXPT/XVLGgd9YI7YWFTVbbySoSU0qHvIA
	 +Ppslkcx3VG707G+5Zu453VD9Jx/NNjZbg9Fz7DzoucGbWcArRRNGVIl6RuOD1KHYQ
	 e0WmrY+1OGLyZBlLKx9tItrLXY04QulbBY0JMDqV7LCELzJZXOdWffcFreD9hxFU9A
	 pzpirvxDXbI2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7DE351134;
	Tue,  8 Dec 2026 04:52:13 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Tue, 08 Dec 2026 05:52:06 +0100
Subject: [PATCH v2 1/2] libceph: check the target tier's force resend epoch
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
Message-Id: <20261208-libceph-pg-merge-retarget-v2-1-7ea502e5aad4@clyso.com>
References: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
In-Reply-To: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: =?utf-8?q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796705531; l=3603;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=byVK31fiXd7A5uco33waUc9f//YVP6S8cGBbHy6x3JM=;
 b=pMzlxV35g8+byca+ASLmAasZzF/jfZ6Hq+YBSqMOmtRWGfLVlFbwr4cfeL/DGCn+ilZjMCxdt
 oAYEaNtkf10BMPgRusua7znRp+1S8HDBMnsYW4tFB7dhdl/Ak804xD+
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

calc_target() decides whether to force a resend by comparing the
current epoch with last_force_request_resend of the request's base
pool only.  When the request is redirected to a cache tier (read_tier
or write_tier), the epochs at which the monitor asks clients to resend
for that tier are never looked at.

The monitor bumps last_force_op_resend_prenautilus, which the client
decodes into last_force_request_resend, of the pool whose PGs change.
A pending PG merge in the tier (pg_num_pending going down, or back up
when the merge is cancelled) starts a new interval for the merge
source and target PGs without changing pg_num, acting or up, so the
force resend epoch of the tier is the only thing that tells the
client about it.  A replica OSD drops balanced and localized reads
sent before the new interval, as it expects the client to resend
them, but nothing in calc_target() notices:

- the base pool's last_force_request_resend is not bumped,
- the acting set doesn't change, so legacy_change stays false,
- pg_num doesn't change, so neither split nor merge is detected.

If the merge is cancelled, pg_num never changes and the read is left
outstanding forever.

Check the target pool's force resend epoch too, keeping the base pool
check.

Cc: stable@vger.kernel.org
Fixes: 63244fa123a7 ("libceph: introduce ceph_osd_request_target, calc_target()")
Reported-by: Alex Markuze <amarkuze@redhat.com>
Closes: https://lore.kernel.org/ceph-devel/20261207141958.1560962-1-amarkuze@redhat.com/
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4bdc8..c3c1c290f14e 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1582,6 +1582,21 @@ enum calc_target_result {
 	CALC_TARGET_POOL_DNE,
 };
 
+static bool target_force_resend(struct ceph_osd_client *osdc,
+				struct ceph_osd_request_target *t,
+				const struct ceph_pg_pool_info *pi)
+{
+	if (osdc->osdmap->epoch != pi->last_force_request_resend)
+		return false;
+
+	if (t->last_force_resend < pi->last_force_request_resend) {
+		t->last_force_resend = pi->last_force_request_resend;
+		return true;
+	}
+
+	return t->last_force_resend == 0;
+}
+
 static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 					   struct ceph_osd_request_target *t,
 					   bool any_change)
@@ -1609,14 +1624,7 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 		goto out;
 	}
 
-	if (osdc->osdmap->epoch == pi->last_force_request_resend) {
-		if (t->last_force_resend < pi->last_force_request_resend) {
-			t->last_force_resend = pi->last_force_request_resend;
-			force_resend = true;
-		} else if (t->last_force_resend == 0) {
-			force_resend = true;
-		}
-	}
+	force_resend = target_force_resend(osdc, t, pi);
 
 	/* apply tiering */
 	ceph_oid_copy(&t->target_oid, &t->base_oid);
@@ -1633,6 +1641,15 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 			ct_res = CALC_TARGET_POOL_DNE;
 			goto out;
 		}
+
+		/*
+		 * The monitor bumps the resend epoch of the pool whose
+		 * PGs change, e.g. on a pending PG merge in the tier, so
+		 * check the tier as well as the base pool.
+		 */
+		if (t->target_oloc.pool != t->base_oloc.pool &&
+		    target_force_resend(osdc, t, pi))
+			force_resend = true;
 	}
 
 	__ceph_object_locator_to_pg(pi, &t->target_oid, &t->target_oloc, &pgid);

-- 
2.53.0


