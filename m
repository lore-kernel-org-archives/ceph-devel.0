Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822860;
	b=L+LjJxBQ8lz7fQ/J9OnwOizozDKPHyLcz6DjpdRPbvWY3e51WkgKmo5jPTwe9X756Os2
	 7N4sw73nEJ3k2ogLR/OqBcJH8mNPO7+Ys3Jc7aIghr/YqsOC9AdeOcNqlhacATJR+sYiT
	 R8XiIfg0LRzgf8Erc+o2rm+sCpHroBjAvmNe5vaOrPBNm/TkE6iixAzVTu0LBHTogO/6M
	 NyvdUL3XkppIFbxSRo6lKFsV3yRoICL/edbDMwqWsvNKiNnUEdAwFIAARhnV2YfGrh5+O
	 Nz0Sur+BHuE6W3bx39MZwAx2XgM/MztsTuKsbNhjfpjdiecVFqc82+9dfZQHzfT2rDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822860;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W47cNv//k2EDQ1qlsnls90ds7xYgejzTB4Ge4E/hiXI=;
	b=WYdgy945UX3mfadQIvXBuF4EXuMfDMgCuN+nOXemN7QNe3o6sQG3R9n6xjBnK+ODhfVE
	 wQF+XUNo2iQycA4HugoSZCBmtIR9QbGTreUrIwfwAkFj0i2zAzVLUDCYigWJzMGHUxLCS
	 K+PkeDjLFAClGui+wB7uwri4MKL0dWzOb4HE/vFAgxhh6OO8O0zSSBza1aSWHCeKz0q/a
	 RXPBOueD+ZyEBwILeEhQlO8dem6lBdQmisBtIEVX0Wcu41MpSUU1P88LpIPtvVpYxAiFY
	 qrhKDuKsSz9bCR8ejrj3CEZCnTRBjBCZC8Oku9aR8bGsrQmxfrUI6gf39kEAb58hc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alepacheco.dev;
	spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev;
	dkim=pass header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=ablGtqJG;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OnGRSCFM;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4D1606A31D
	for <ceph-devel@vger.kernel.org>; Wed,  9 Dec 2026 13:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.alepacheco.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=alepacheco.dev header.i=@alepacheco.dev header.a=rsa-sha256 header.s=cf-bounce header.b=ablGtqJG;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OnGRSCFM
DKIM2-Signature: i=1; m=1; t=1796822859; d=alepacheco.dev; mf=PGIxYXVqNGdw
	a2lmdnF1eWRpN200ZWx6ZXhwaG40ejJxZWs0NzY2ZGl4b2dvbDczeHl4dXFAY2YtYm91bmNl
	LmFsZXBhY2hlY28uZGV2Pg==; rt=PGNlcGgtZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Eo99QMZyoDsQhcz1aRupZ4B339qdvB8cyYLKUCY0/jgFhITjqnP3
	DtWKliWYTDSLvMarCMcYTYYLQBZIltFocoCvm3+QLGmqyf+JZPqZdOIhdJhpmxT3Y8ArF1/p
	Vruy3axhsJ1AgRK0alO3hV4tpRXINomhO83WF158V7arkHDqSnsxleiQD5yKQLmNnYTEC+4X
	lgfRw2VVb6100/oB5XobJLNMPuFiHl+WtJGcQKkeK8wwwtl5KNOaOx1kgu/V4tsj8L5fTN/v
	xKL63O3z3F15RLuNTMCdXOTOoTOtFys2f30pgDtkx0vG68Ridm6fCVCDhGOwYG0wURH+D/0b
	CQ==;
Message-Instance: m=1; h=sha256:ieiTgm5phmV1una+q1Gxvl2ActnQ09SVbHUVAfUv
	wtw=:aMnUSd7b32ayDdiinxFnCAkHW+nH+I7bh3YbPocv2PA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=alepacheco.dev; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822859; x=1797427659; bh=
	W47cNv//k2EDQ1qlsnls90ds7xYgejzTB4Ge4E/hiXI=; b=ablGtqJGegzfZEPrDatltobsdZU
	TmbiIcDYetEX3IVXfwmpHTVn00rCs72ETy8h2E/twU/rkPSV6TP0totFob6w4VnPiBmGGVsaCOY
	aE9T4pFhLxRxJbV3AOhWTE3VgURvAa9pZxrMOjYdly6B+jNkPZ47Y7YvF4un9Ko1VDZwDOpG2vT
	fbw3SPezZ1wgNQW3gQSWSmZ3Gt4Db4HxragrvImU6T1lkWj/DasbjvFk3TTAZ5Fj9cX24igJyBj
	R1l0cWxnvlfv6NIIrXjK9F+UdGn7JwmiCbvg93AeJ6rYszc9b0PVCYmgqRJE01reL73InGVonHc
	Qp+NvvDroasa9rQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796822859; x=1797427659; bh=
	W47cNv//k2EDQ1qlsnls90ds7xYgejzTB4Ge4E/hiXI=; b=OnGRSCFM1/egd7o8XQ+vcfWqK/T
	idfDJDcdt82W2EghkV6TinUvfuP2w7caBAcSlbKAMUm+6Xrz2H7NDwFX99L+MG9OvyGnvXflWOH
	b5yoKLJJcez/H3+cBR7iDYR1C/EeucwD7/7nPn8hp9zOFkAHCfdlUNdKHmJkOi4XwazEusZ3JY4
	F0Yimi4PkYRCB66515OZP9srNF/0VgmvAw3KTjOs5UUFkpM5XIltE/NGIqzC7LYNPaZl1T+L0Wl
	0PHkbvUwpQxMowrDGhe666JWwQFQxFLwgYCMKfZ6LCN1GBGDI2DIVhsXgA/EIf0YCJm0SGSvc7w
	koyI1EZC+J5jq6Q==;
Feedback-ID: alepacheco.dev:5:3:Cloudflare
From: "Alejandro Pacheco" <ale@alepacheco.dev>
Message-ID: <apvfarAmdqw0EHuj6E2efo9YJJE1L7KJL7Ib@alepacheco.dev>
Date: Wed, 09 Dec 2026 13:27:37 +0000
Subject: [PATCH v3 1/2] libceph: renew initial OSD map subscription on
 rejected map
To: "Ilya Dryomov" <idryomov@gmail.com>, "Alex Markuze" <amarkuze@redhat.com>, "Xiubo
 Li" <xiubo.li@clyso.com>, "Viacheslav Dubeyko" <slava@dubeyko.com>, ceph-devel@vger.kernel.org
References: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
In-Reply-To: <aOrUHg5lRM2U3HfM7Ioh20JPFp065RQ8ELce@alepacheco.dev>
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
with no OSDMap installed yet) fails to decode, subscribe one-shot to
epoch + 1 so the monitor holds the subscription quietly until a newer
epoch is published.

When that newer epoch arrives, the monitor's check_osdmap_sub() sends an
incremental map for sub->next >=3D 1, which ceph_osdc_handle_map() cannot
apply without a base map.  If no OSDMap is installed at done:, do not
call ceph_monc_got_map(..., 0) (which would clear want); if incremental
maps were seen, renew the full OSDMap subscription (epoch 0, one-shot)
unconditionally -- including while the one-shot subscription is already
marked wanted -- so the monitor replies with the corrected full map on
the same connection.

Written with an LLM coding assistant.  Tested with KUnit on UML with
KASAN by feeding ceph_osdc_handle_map() a rejected initial full OSDMap,
an incremental update for the next epoch, and a corrected full OSDMap
over the same mon_client connection.

Fixes: f24e9980eb86 ("ceph: OSD client")
Cc: stable@vger.kernel.org
Suggested-by: Alex Markuze <amarkuze@redhat.com>
Signed-off-by: Alejandro Pacheco <ale@alepacheco.dev>
---
 net/ceph/osd_client.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4b..f24da33ac 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -4177,10 +4177,12 @@ void ceph_osdc_handle_map(struct ceph_osd_client *o=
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
 	int err;
@@ -4219,6 +4221,8 @@ void ceph_osdc_handle_map(struct ceph_osd_client *osd=
c, struct ceph_msg *msg)
 		} else {
 			dout("ignoring incremental map %u len %d\n",
 			     epoch, maplen);
+			if (epoch)
+				saw_incremental =3D true;
 		}
 		p +=3D maplen;
 		nr_maps--;
@@ -4245,14 +4249,32 @@ void ceph_osdc_handle_map(struct ceph_osd_client *o=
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
@@ -4278,6 +4300,17 @@ void ceph_osdc_handle_map(struct ceph_osd_client *os=
dc, struct ceph_msg *msg)
 bad:
 	pr_err("osdc handle_map corrupt msg\n");
 	ceph_msg_dump(msg);
+	/*
+	 * The initial OSDMap subscription is one-shot; if the initial full map
+	 * is rejected, subscribe to the next epoch so the monitor notifies us
+	 * once a corrected map is published instead of leaving the first mount
+	 * stranded until timeout.
+	 */
+	if (!osdc->osdmap->epoch && failed_full_epoch &&
+	    failed_full_epoch < U32_MAX &&
+	    ceph_monc_want_map(&osdc->client->monc, CEPH_SUB_OSDMAP,
+			       failed_full_epoch + 1, false))
+		ceph_monc_renew_subs(&osdc->client->monc);
 	kick_requests(osdc, &need_resend, &need_resend_linger);
 	up_write(&osdc->lock);
 }
--=20
2.53.0


