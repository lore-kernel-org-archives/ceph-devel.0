Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441158;
	b=ISg1NW3Pj+E+cv55CZmfAVjEM0tK62AOpF167O4Fquzy42r+TuZKDAaPNjoLscpEDRcm
	 7ztnI6xDt9x5VsH9SPrvGBjNabOVdnZtbl2/PO1KCh9MBD5aYjBgC3X72rmyZiBuskHG6
	 SdqIHsAVNYjp2EG7rsTfp4wCvaDokAXTBp2py8T9QjfDaQFZTgS0I4P6sgB0/9m9klalu
	 JP8HyrBBezNYRZht/Zn+N6dVQet1OLpqIltZP+P6gnca6xNRUbiIiGNFk29MC10zDwjPZ
	 ws6LUhaxwN50EJTodztiE/Q27+971KSszCwBtY5IHspUk2lHubn8nV5Ev32tnExuVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
	b=Kta6c8pZ+hDc+wRZMRVNkw2ZLhet4ivRkBTyCN3L8rjyHGXB7Ikkd65/IC9VjwYBRv8q
	 RsDRpskoEoTGj63nahWFm1zeZaZxU5cKTfGp0Hh5w3Urujj4xi51YozOvw8+OdIpmchPc
	 cmWpMzpVoei+X7qs6ukoyGe9RfK2DREy0UkJVs7gX/xr+Cul9ig0tDwT09/nwaD3XjCGP
	 MWDGhfBr69p0WwHxCuZ9clJMe7w87AwWX5UKifRYwb24UJiAG8za2v1X3+2c81XoMYsZ0
	 OrYJf7Gf9MHEcBN52kYQ0b9q01rTimnO0Ky6vsTYpJVqy9nyY1CWhbO5ML9VcCZpMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35490606A69F
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35490606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=bnirDDxU
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14167115e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=bnirDDxUqOpKa+kJARHRJ9kQwlvLghedqSeTPZOHIZMYCaokwAGbHTMc5CSDSKidCv
         SGK2ko3ygdn9+A8YZ1fR3qlwmn+DqqNyufEqv9sIkOdBlpbJvhkc1uS4MX5x6bzUmG2W
         JIdzUitfDbcy3O64FKDwhi6xj9bkKWHTHrgY6lXrd8Y8Z2OkQ5m8N4VA0AwukxsxWdwD
         H2XX/MkjDalicnjqBvmDrRjyzbFRySPDO08yb8JolNgDPq/nBc59Y3JW8ALfb1pcWs5L
         2JIWOthQveLhhpwKwKtA6/KjXK+nW+3ydRmiINwC/CbsFlAN32DIvGlB/MpFWbzycohb
         C1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KIlE6yEL7XWEOw6JXO6JndjvihGd6jXaxbarzxA0DQw=;
        b=cX3OBiDcD0o0RsdU8Vf+UF9CB0upa97XuEl7UywPRJiuWJjYsrYheZkYF0hCqObFLT
         4yBpLZJRXjxpOmMxZtbw7KfO8yEMwhGQ3QGAnYABZC+RkUn7IlMHDwYM6Z6QCcxsoPCC
         nE+C2fbT4goAjpKHyI6j+UeviaXNqOGtgj+JSGIBowNIFzVrSuPFUEpTE/zzC+Cmbjwl
         NSfu6ehsTOWEsBPUmY1RF+FmKx+durmbxTRPVTeWBJXj3xXMoVnReT1nLmGQoDAmZjIf
         j4DRb5MQVcyQNuBzqRL7AwGzAQQ20MgdfIegJ1iupH3RQ9ebPTiq0Mg82dKvBrftis+N
         Buow==
X-Forwarded-Encrypted: i=1; AL+hErFoEE1iW4MrIImm+8COYhPMWOY4zLCg04ttCotMc8xAiwfkUw0Apej1DM/DuoTdT7C5Y/W0tPi/Ziq9@vger.kernel.org
X-Gm-Message-State: AB4q+uGr4WZekvzOodwdJh2RKgKc1VuV5L1DPUI+jetwhtr5sxikrX1D
	rBowht4hcsEgqc4MmpFRBlVEcJiKkGb9DPcmYASa4aIfqkUvqBvYBCTaq79h+XAob00EE+cA/Vd
	hbhzjKXc=
X-Gm-Gg: AZFdTZeaJUJu2Y/OK8YZcHsKqjWvSRn2duK38IRP+FXeXIK/bFN7POCJaw72qcaQwcB
	9H8utO5lqLxTGF+SFxg1X3rvPvAanJpdFqPYDpPYwPzmryTeEJmALqVJ8WIfWypgjTVDRDa8yD1
	LEVDf6H8FSWD1vaHYMKCN7r/iA3QWhvsTi4zZQ/MoAUiCJNkC8Ew/0xY1n7a++RErYeFtupOJL6
	X4F+iEni86mZ7JjOpGf7LV6d+PIph2axocg9SKcPe9JK5yxbAGAiYg0xVu/mKukQ4eaCEZqG+Il
	QvwaxsQeaj7RH2qdvACpLLCBkKV1zIUVuzGLmYiQhsSRq3+HIToy/OwMFdsMexzycGZ8PZylAeI
	A9Eq7JHsfH3Um6pLc5cuHojsnZJTPP/cY9AJEhPmt6DbxcTMo4rq/serEOeTpR2jjsB2enGprGO
	rrvQyrGJ9R/0hXhGa8oAOKm2Z0jLe3vZoHqE8vR9l2r3BFrra3pxXn8GdXVKyHc9VqsJpT6L/1W
	w0qgv6KOvmNV0bqlpGMtKnUfVdv38wJsIdkmYRvSUhhW9AB+p5mbN3lKMyTnV7wgf56e8iUPYc4
	hBG/M2KlcOvgGFd0vuIKgBJNNyenWv0VLqyE9hssEgg31GgPsoa/m1KjhjURvcFT75TJc7XWA9C
	68tgjhj2M+zx/7K9JwVlzmyktq3tt35UL5vgXhGLDADP0B4SUGg==
X-Received: by 2002:a05:600c:524a:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bd92c72b39mr66106025e9.1.1797441156541;
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 03/16] ceph: wake unmount when the last request is unregistered
Date: Wed, 16 Dec 2026 18:12:11 +0100
Message-ID: <20261216171224.1546604-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c2c408ba41ea..59ae0f4397e6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1368,6 +1368,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4233,10 +4237,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

