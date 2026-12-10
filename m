Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872012;
	b=mpo85cG7e8U8I3Kef0YKzvTCAgE47ELYRumFTLwuk/Km/G+uCHCpd/KfdDmsHAxUN3YY
	 vjqJk84AXIzvg6P0zhYDvG0Qh6jHCX19EQnxGzP1RBtJKFOjDsFaJlPOb9BaGCLMcSiT2
	 dekr7zCyHGATpm7tW47r88OSEBa4KSOsWRd7pv8sVOWdgbCg/0YXsE0UJf3MiOyYnM4kB
	 cnhNSxCjOZlIySgiZerEL+CkFD1Ih+M3zOC9fp60Myepr+l07FNIWegEEYtoKBVXTzbsA
	 o8a5yJHSXVyY6cDWguQNElkw2PJ8I//1lirDrONS7DqnagHV/kZlwmRZggdbN06s6Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872012;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xIGbh5gy6LCak3PQAVJpz13kflq4z8671Wx/piuvP1A=;
	b=PvaHsE/VH6Yd0E/CBGFKn4hWjf8BVx3Z1RuRw0Bydhp3lVe/Kct/tjHlRV4+PeToOwzd
	 N1N23uEwafHSIGZeuWeIzYUFsWsTu3SuDkFIMQ6mKcQ/FH33KDA19iPE5D8kG4HZwPAEf
	 KBxM/4vOV0onNBVJhrghJS0Ks3gB2Xn86CcIejZj5yBAZumSJeMdrlcvgF26GUS5/EPTv
	 X7Pese/DhkOr5IDr7uOgrpOw7iAs2jk746hJKh1CTDTEMEtpj5p+zg/47gg4Qz5p08SRL
	 8IobDC5/NZAEv65WZGE06hoax72Vcut482o1I69d0yORs2ofY4yGpcDHWnbi9kFNmMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5FJ4awe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6105606A329;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5FJ4awe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796872012;
	b=x4bwPyZGdDmQAspwQTci0AaUlsCFubSEDGPfz+pwNc9ZKg3cofptYoC5OFT2Wz8RXl2Q
	 NYqGypZgl/LnO7/SFmEL3W99VNFgOvSVNEk+E3cojNM1jPOH9tRjokQ+5/oV8sSEF5NTE
	 obKWkI3u5D7c8Z6fmq35TzS1rKezwUgzw7pPtz3jZw61Hw2Dylxj9+l0P3YTK5Ypl9uHg
	 3lKq1+pYV6D/Z12N2nagAn0mUH42ikzleKATu/z652qa990D9ZA1hE6nR6Rg1ekI6bDSV
	 UVQssifrT026FpPnp3c5VrHVhiDNPkkZHWFlbg1sXbhY+KZYvxDqESm7MKHjMowSbTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796872012;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xIGbh5gy6LCak3PQAVJpz13kflq4z8671Wx/piuvP1A=;
	b=J5ca9nV53uMBO/mP9FXJHL2655WYkaYs2HCGnA6oqKQjp2LCTd9oWc7Sx0kNQXTx1btB
	 rvHlQAGq4tiFmu+ySw7PyPeWuEULmAR9+6E2AWd+KtkvkWm709ts8+fFymx6VfWjo10Xh
	 mHma01xK3ZjksrjCxlARYjb/o34IqWd4CKEsAY83S5IbhfSYLFXusGNBFpVre0X/uw706
	 jGUFlnNXKln/36GVA9DwDFCsFhz9VCczjF+gz9PIgzR+XCAYQygf+hgkJbEq8X10knvME
	 QfI2rfBzMlurRxEkznA4VyOm5BYh9VDcXAjHZTjs1SgdTmVoqJdpETOz/oUvQaTBdkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2FE471F00936;
	Thu, 10 Dec 2026 03:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872012;
	bh=xIGbh5gy6LCak3PQAVJpz13kflq4z8671Wx/piuvP1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j5FJ4aweDK3DdAJ1HcqZIlP/nsXxxFc64omOdldA79FwFlhVV1RZrn1LAa5aVHaD8
	 lfVloOM+lzc1WdqmPpOJ+7sUc2p+nPMnos1/1/YOorNPS2dYksInGA+aMSIRS4bFoF
	 EvY5Eb7T2RGTmHjenm6ZAJ7kks1JE2fP2HziGOPkkZ/L6dg8p8FfiB+/sa21wornyt
	 RKGiYi15Gj7cquDs6lG1Y8sMhj6jYBbNKfIFtPfUw+0GdkJK+mfUhNmwUgRK1U49ud
	 C6jIdBiEDXd4QJCAjt7T8Fr6DGXj2wzgqnOD/VKRYW3NPa98GT+xxAiiIR9ca1Brw1
	 7fFH2+BpToh6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B053A51D42;
	Thu, 10 Dec 2026 03:06:51 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 04:03:27 +0100
Subject: [PATCH v3 1/5] libceph: resend replica reads on a new interval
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
Message-Id: <20261210-b4-libceph-upmap-primary-v3-1-8d0bedf164bf@clyso.com>
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
In-Reply-To: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796872009; l=2952;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=Ng39xY7bnEmmJDRT/gbq0PN1osqPAvIhSXxh6+L0cNQ=;
 b=/iTfGRFvAJ2mZxNpfWaV7E7BrUNM5OmSJCqyjiN0fMr4IoUvm8dj5rTUT+htP3hvNjgi4dc4X
 st/fmotm51xCbgwfDO/9gLqwUFjVUP/wttQvIo7kVvR5mImrRvIYcw4
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

A replica drops a balanced or localized read that was sent before its
current interval started (PG::can_discard_op()), on the assumption
that the client resends such a read on every interval change.
calc_target() resends a read that went to a replica only when the
acting set or the primary changes, though, and an interval also ends
when only the up set changes, e.g. when pg_upmap_items,
pg_upmap_primary or a CRUSH change moves the up set while a pg_temp
keeps the acting set for a backfill, or when the pool's size or
min_size changes.  The dropped read is never answered and waits until
the acting set changes for some other reason.

Check for a new interval for requests that went to a replica too, as
is done for linger requests.

Tested with read_from_replica=balance on a 5-OSD cluster: with
nobackfill set and a pg_upmap_items entry, a PG had up [4,2,0] and
acting [4,2,1] (pg_temp).  Its up set was then moved to [4,2,3], the
acting set staying the same, and 40 4K O_DIRECT reads, one per object
of the PG, were issued from a krbd device before the client had the
new map:

  +----------------------------------+--------+-------+
  |                                  | before | after |
  +----------------------------------+--------+-------+
  | reads not completed after 14 s   |  28/40 |  0/40 |
  | reads resent on the new interval |      0 |    16 |
  +----------------------------------+--------+-------+

Before, all of the stuck reads were on the two replicas, and they
completed only once nobackfill was unset and the acting set changed.

Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Reported-by: Alex Markuze <amarkuze@redhat.com>
Link: https://lore.kernel.org/all/20261202131101.582425-1-amarkuze@redhat.com/
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index ad1f4e2bf0d2..66c19fe0c53e 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -1678,7 +1678,16 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
 	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
 
 	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
-	if (any_change &&
+	/*
+	 * A replica drops a balanced or localized read that was sent
+	 * before the current interval started (PG::can_discard_op()),
+	 * and the interval also changes with the up set or the pool's
+	 * size alone, while the acting set stays the same.  Resend such
+	 * a read on any new interval, not only when the acting set
+	 * changes.  The primary does not drop requests that way, so
+	 * this is only needed for the ones sent to a replica.
+	 */
+	if ((any_change || t->used_replica) &&
 	    ceph_is_new_interval(&t->acting,
 				 &acting,
 				 &t->up,

-- 
2.53.0


