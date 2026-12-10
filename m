Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898427;
	b=irE15wKmrbgcxyFHKw06TOxKiXGyS56mu2zmIJD1QtC/SquIv0jnJNor0LgVhwNDdUm2
	 SvtKoOOHLnCHDfAYlQ61RNPxRWnVgXNd/e3cE2znO52/q8ERY0gWBtwb5vvX1JuhhbIxX
	 tzAIY+OwuwgNjWMhKKA5ffGpLtrwynWKBTWwt/Ufn6+Sbls/k2tlpZkhsWnHvwzR5lj9X
	 wwQ04WjBoPJGu//xkNjED8ejayrZ5ITAnlW+UK7N3poCYGJksBQyZFm24+9WMvqxIJ3Rr
	 FCUrfIQeLNS0ZkEV/YGH1SeTDuOeyPIp5JVN1MVqH3XUJZqRp2KF2SQkMfTBzPWXZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898427;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XcfgpVzvMKJ4RVlQX84idUbdovxHZIyimjsxmRdDG8w=;
	b=QTRjZA2e911ELZyV63ho+WaQ8+9E6MUF4i2HppO0DpGFRv/mfGUowMmZAwHDzoJ+JI04
	 pN60IOG/luVevIbwP+CBNKlo4/rgUZD1lw6GLtw/aNc7OCaQJQOqtmnMC+G0UVdShrvVb
	 pmO5Ngth3BJaNTtuFlWTwjjLzL13i9FRBIUkLVwwXOljQSbtmFetfZ5cpbpY3hNisa9Zw
	 TrNU3R1rfinkr/45gOVyiYQEtSftc1X/+VUuytR2GkL9RuWVr6npnrDACkzbDbpe39yH8
	 TS1hT3gjuPdV4cdP4hM1SMcqq7XLzfDFeLV6A6KGY6i+TNuulcn4Kr/cvOSfIbi/sRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=FzSiWLT8;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NJr0rG1r;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB172606A31A
	for <ceph-devel@vger.kernel.org>; Thu, 10 Dec 2026 10:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB172606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=FzSiWLT8;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NJr0rG1r
DKIM2-Signature: i=1; m=1; t=1796898426; d=alepacheco.dev; mf=PGIxYXVqNWUz
	bDI0NHB2Z3FtM3o2ZmpsZ2pqMnd3Z2ZhamRycjZmYnF1NngyaWhoZnFzZWFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:D/wrMBmJ1X/f31G0/A4E8Nq1OXk5fvepSz6laX2awOrM7WFMahha
	kLoWHixOW0viPuGfB/YUVD7fjZ22KkcN9xWml7sRQGmhcvnyoAKBBaU3ernmwaiqSZNFObir
	hcz/wqrPOs3JeRhl6+cCdti3dF3WZDxi0Ra48v9E2hfrEALQp8D5hBPPoorzW+1gXqNJ60Ut
	2MTpVxotO2QUOjd6/rGllQypjPzScufDGGGmpBw1lrb9NxuL+f2t9z+5CGux184fearF1cI4
	VKOQDOSCIieAcePVd4OaIrShbUyAJ+3EGgSltMkhwfrWVsD2GOMUdBCh2i/DuBQ+TJAuHzhh
	pA==;
Message-Instance: m=1; h=sha256:OfkE1BAMrLnXo6p4zvZMMruzwniNc0anh8xQ/k2m
	o9c=:VI3zJpRj9UN+E4BpDldZJSk3AUl1rkEbtisybjVIFm0=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898426; x=1797503226; bh=
	XcfgpVzvMKJ4RVlQX84idUbdovxHZIyimjsxmRdDG8w=; b=FzSiWLT80J/9i82Xv9uevj3G0eG
	nbuDcM1XSozMW5tbwVNMcRuil3/fL36K7XVuIh8rTJpdR/QVmcfMSaEddT5/MmpvjWkItbQlxDc
	LoeOKLHACDD4gmNlSAoerKAr9rEM//PrFy0M39RhMRyKEBJwtCqylduEvUgxL515OX/Q1MWFk5d
	qMhTSjOZL3IIkq6U7DEYwbX/Xu1WsmIhk9JPZEAN7gLfSZ0GDjvTw/Yp+X7l/F74qBscSe2mMKb
	c/d4h7KrpYonP7CiqiOAo1SNrZL8mnMzSVKGBEn3w19/jUmhZatcUHF3cukE7L2xZVeoXbnYmJ5
	sUpwdcwE20CmDWg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796898426; x=1797503226; bh=
	XcfgpVzvMKJ4RVlQX84idUbdovxHZIyimjsxmRdDG8w=; b=NJr0rG1r5ppQ5kKldnmMIhJEPOy
	BpCNJfbruzL+NNP4Uwj57Rxa1NmbVz29uVXBx+izh/4vw8vMr07SPA/jfvg2RMP4wb2zgfCMf1/
	nQjhG1pjrHhbA8rJ1v4dtHbGYH/mbqwtpMYlMxlS30zaeF4sIKt8+Os6sj2phOZHfgJ0YFlyaCA
	aNvmErR45CoiyM6JJPlkvmwgL1vw/ohDgIrUJgWKmfUOFJYeekSAq75BAViiuXoBzWx7jidDMUA
	ySQVT05Y6tuBQszehvPqFBmG5+rBubHXlTviBHXuIHTjBQhbNS4dhgoSXCdyIz3WM4tuTJASnDa
	n+NJC12bLUmPLUA==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <ZmUd1bBqmhYiydYho70LEkg8hdNnuPHx77vN@alepacheco.dev>
Date: Thu, 10 Dec 2026 10:27:03 +0000
Subject: [PATCH v4 1/2] libceph: renew initial OSD map subscription on
 rejected map
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
In-Reply-To: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
References: <83hCxKG0QABuUYWG0UjFdnpqHujydUjbqrGv@alepacheco.dev>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ceph_monc_open_session() subscribes to CEPH_SUB_OSDMAP with epoch 0 and
CEPH_SUBSCRIBE_ONETIME.  Once the monitor replies with the latest full
OSDMap, it drops that one-shot subscription.  If ceph_osdmap_decode()
rejects the initial full map, ceph_osdc_handle_map() jumps to bad:
without installing a map and without renewing the subscription, while
monc->subs[CEPH_SUB_OSDMAP] remains marked wanted.  On a stateful-sub
monitor a corrected map published later on the same connection is never
delivered, so the first mount can time out even after the map is fixed.

Re-requesting epoch 0 immediately on decode failure would spin in a tight
loop with the monitor resending the same bad full map until the cluster
publishes a new epoch.  Instead, when an initial full map (epoch > 0,
with no OSDMap installed yet) fails to decode with a non--ENOMEM error,
subscribe one-shot to epoch + 1 so the monitor holds the subscription
quietly until a newer epoch is published.

If decoding fails with -ENOMEM, the current map may still be valid, so
leave the initial subscription at epoch 0 without an immediate retry
from the error handler; a monitor reconnect can then retry the same
full map once memory pressure clears instead of waiting for a newer
epoch on an unchanged cluster.

When a newer epoch does arrive after subscribing to epoch + 1, the
monitor's check_osdmap_sub() sends an incremental map for sub->next >=3D 1,
which ceph_osdc_handle_map() cannot apply without a base map.  If no
OSDMap is installed at done:, do not call ceph_monc_got_map(..., 0)
(which would clear want); if incremental maps were seen, renew the full
OSDMap subscription (epoch 0, one-shot) unconditionally -- including
while the one-shot subscription is already marked wanted -- so the
monitor replies with the corrected full map on the same connection.

Written with an LLM coding assistant.  Tested with KUnit on UML with
KASAN by feeding ceph_osdc_handle_map() a rejected initial full OSDMap,
an incremental update for the next epoch, and a corrected full OSDMap
over the same mon_client connection, as well as an initial full OSDMap
that fails with -ENOMEM followed by a monitor reconnect retrying the
same epoch.

Fixes: f24e9980eb86 ("ceph: OSD client")
Cc: stable@vger.kernel.org
Suggested-by: Alex Markuze <amarkuze@redhat.com>
Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
---
Changes in v4:
- Leave the initial OSDMap subscription at epoch 0 on -ENOMEM without an
  immediate retry from the error handler so a monitor reconnect retries
  the same map, per Alex Markuze's review.
- Rebased on ceph-client testing (27102e1331bc).
- Link to v3: https://lore.kernel.org/ceph-devel/aOrUHg5lRM2U3HfM7Ioh20JPFp=
065RQ8ELce@alepacheco.dev/

 net/ceph/osd_client.c | 45 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index ad1f4e2bf..e540adb8a 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4215,13 +4215,15 @@ void ceph_osdc_handle_map(struct ceph_osd_client *o=
sdc, struct ceph_msg *msg)
 	void *const end =3D p + msg->front.iov_len;
 	u32 nr_maps, maplen;
 	u32 epoch;
+	u32 failed_full_epoch =3D 0;
 	struct ceph_fsid fsid;
 	struct rb_root need_resend =3D RB_ROOT;
 	LIST_HEAD(need_resend_linger);
 	bool handled_incremental =3D false;
+	bool saw_incremental =3D false;
 	bool was_pauserd, was_pausewr;
 	bool pauserd, pausewr;
-	int err;
+	int err =3D 0;
=20
 	dout("%s have %u\n", __func__, osdc->osdmap->epoch);
 	down_write(&osdc->lock);
@@ -4257,6 +4259,8 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osd=
c, struct ceph_msg *msg)
 		} else {
 			dout("ignoring incremental map %u len %d\n",
 			     epoch, maplen);
+			if (epoch)
+				saw_incremental =3D true;
 		}
 		p +=3D maplen;
 		nr_maps--;
@@ -4283,14 +4287,32 @@ void ceph_osdc_handle_map(struct ceph_osd_client *o=
sdc, struct ceph_msg *msg)
 			dout("taking full map %u len %d\n", epoch, maplen);
 			err =3D handle_one_map(osdc, p, p + maplen, false,
 					     &need_resend, &need_resend_linger);
-			if (err)
+			if (err) {
+				failed_full_epoch =3D epoch;
 				goto bad;
+			}
 		}
 		p +=3D maplen;
 		nr_maps--;
 	}
=20
 done:
+	if (!osdc->osdmap->epoch) {
+		/*
+		 * No initial map is installed yet: do not clear the one-shot
+		 * subscription via ceph_monc_got_map().  If the monitor sent
+		 * incremental maps we cannot apply without a base map, renew
+		 * the full OSDMap subscription even if it is still wanted.
+		 */
+		if (saw_incremental) {
+			ceph_monc_want_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
+					   0, false);
+			ceph_monc_renew_subs(&osdc->client->monc);
+		}
+		up_write(&osdc->lock);
+		return;
+	}
+
 	/*
 	 * subscribe to subsequent osdmap updates if full to ensure
 	 * we find out when we are no longer full and stop returning
@@ -4316,6 +4338,25 @@ void ceph_osdc_handle_map(struct ceph_osd_client *os=
dc, struct ceph_msg *msg)
 bad:
 	pr_err("osdc handle_map corrupt msg\n");
 	ceph_msg_dump(msg);
+	/*
+	 * The initial OSDMap subscription is one-shot.  On -ENOMEM the
+	 * current map may still be valid, so leave the subscription at
+	 * epoch 0 for a monitor reconnect to retry it without an
+	 * immediate retry here.  On other decode errors, subscribe to
+	 * the next epoch so the monitor notifies us once a corrected
+	 * map is published instead of leaving the first mount stranded.
+	 */
+	if (!osdc->osdmap->epoch && failed_full_epoch) {
+		if (err =3D=3D -ENOMEM) {
+			ceph_monc_want_map(&osdc->client->monc,
+					   CEPH_SUB_OSDMAP, 0, false);
+		} else if (failed_full_epoch < U32_MAX &&
+			   ceph_monc_want_map(&osdc->client->monc,
+					      CEPH_SUB_OSDMAP,
+					      failed_full_epoch + 1, false)) {
+			ceph_monc_renew_subs(&osdc->client->monc);
+		}
+	}
 	kick_requests(osdc, &need_resend, &need_resend_linger);
 	up_write(&osdc->lock);
 }
--=20
2.53.0


