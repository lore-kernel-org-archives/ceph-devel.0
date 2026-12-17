Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=Qr0+DGjLzjeLF6+o8v9pn9Hw1NutRbX2omkxxE8dnwWv0uyQMIEbpb7W+/0k7BYLbEXy
	 FJlq9YL16nervLVKsEKlyiXt7JwDoF64eyE19amy1OqAXtBi/d5faOj7/bj3DwflyW2Ti
	 2xYGPqy4l9iHM20HRAY3ZTTTJYU797Dz03neVqCxneFG605D+2uAFhdB8MfyopGDqDEfW
	 pStdR+ailCCf9MPDFk4F/LjjYPEOBh0JUfR0kgLvZuZl+Hc647qRpQwf3QSOSUTkZwzK+
	 4lzllBCVMdw1hQuofoxTxN5ZycO6yOnMVpfd/wRxViRNxT+lRQD2Fl5mWDckHeec2WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=TKEIZXtLThb7F/e/xc3eT1YFFt3e5ftTA99yg/Hi2xfm+qMWos1CwC8uyh+Veb403a2p
	 J6wHf8mDUEyNfqS4AHhAkBqTEEkGg+e/Zghwdn3n54WMNCUdrH7y2t2ipqwBYa6NX7M8o
	 +u0yLrlKXtNWQX1szaajomP4o7Aup0QY/uZXgD8bmvOOZuWBoP3Ll8RvbKvuWBBJZZ1nz
	 hawLdbD5ccaZPBIWGxW+5zwM8hIq/V8sOyrqqWPMrx3mYSzXT4nIahxtBwkPW2BT7N3/w
	 cEImdj1IBY9+ZYX5EbR1dQ7pZi2JWN1V6WayZ78A43auzMmU43nPqkRRFbMSfW/zs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V/9iE2ro";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B20606A33A
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B20606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V/9iE2ro
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so574158f8f.3
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=V/9iE2roDC9wsHhVa8cgRVNEYxJkEsS5sdS0qKiNQdbjec06zrcTLqLANMKIgEfWHL
         7SRtZ9ATnLiLrnoHNIULRIPScHwqYk77JkG3EJVw8SPQiWj6TWVw2otRap/5De95uoKn
         XlsI61PJwROvPtW9j+DB1KoV6uPhZd7W5WnOi5qlSQ2fdBLFmVE7g1zFyWsp4N+JmueN
         CY4ViMHdWT36d9BLRkaHvR5ivuKkZxOH8e0gD96wjTf+6W30qK2TdRAWcDk1NkPXHUy0
         Tsw/yMbUxBVRB2fgdIMX6Y4Tw7od+lrt1mue0J8tv+LbM0zGn5PyQpv5JbAxQvXKN0Nb
         B2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=I76W/f7BMww2f5TbM7aG9/xpFev3XCdfeIxLDnpVfCWmRpLiL4X9VPTlrVgihoc2YG
         tk+dKMcLd49lP6TZ69B/cEhxO9h1wWskonJaaFnH9+DPnsI5nLzBzsLJyfTW84n8Pqfe
         /8348teamn1UDzVUxwjG5FIlaYWmewTcXY6ka1Xy9AzF3TP+Q/uHr3SfvT88LOdXfxfd
         MUCP8UYyhFOHJDi0CgKmRFwKAmvcUzd3E38VfYW2fh+32cX7At2yJHRNnWslTSxI6XDe
         M4kNPZZvAM+i0XqxyK1oQfSJt51wyHyOCueqpMxq2U3JVDJ4ffNbN444sDNdgsXo+bDC
         se5w==
X-Forwarded-Encrypted: i=1; AL+hErE6lL/hMy3Sr9Uk3IqNxvYQ8giXkYBdaipFtDKLzs6H1xwAOX06iNUcfG1CyZZb5c0e1Q1VtpHd2rPH@vger.kernel.org
X-Gm-Message-State: AB4q+uEWWRsA9ywVGOE1YeMrCf/UxqaBk0OJIQ6bQzkiNCyhw0tOKSrE
	itQ6TDw1aIId/hqFUNf6KDNCIIpxkpzKd94/GLluzEh/W+hxm7ErCx78Ae6tLJdszzA=
X-Gm-Gg: AZFdTZft2M8/WvGwLA1HmynHOUKEJ87ucneDEPlXEQsso05d9YMHRlY/AxYsoL0N63A
	CFYNuGO1CkUEzReAwhAo9E6R29Ty6NsyyImE2JGHxn/rxSTeOldWBqiv0XKWHI7+qLfJiLO/ARZ
	40uCCH78I0NKilDUUzKtxG0/PR7YDvvl/XpaZjC69qYPIaEUeR3xancPEFJxTEH1UA0oXfU4IbD
	uEWzDZxJlE6P6xHF+DDlEG9r19hnuiXCz1T/K5zUgy67OGMmBOsu/qBlcB9o5NotxKuAUxO7lbK
	JsCXBeS206daq62sUGlp4V4nhqYcmP+pdRd3u+eDCcZpBsUEi3h/f/7VWgF6CN7JMH8t/vERonl
	ui94JMWFQpzYNoiqG4hO2ncIA8X2d9mGVQp3axE5u+ft7xGjthy2iO8Jd055GAo8AZZjMG5hMWZ
	qdRwJK76Y0PYyGQh5d+HFOgSzouFK1cGAMoBFy9cFL0kvsEV7EmN4hWmO3kph/sJccXYz5jDFsh
	xKBEyMNin4StwVIDzh38SoYy49u/cJXwaWpFrVNOAaEYtK6oH8yK0q/TRTR+JSy0b6pM2iDOxXD
	tPhezu3Fp5FOkRmNwyN9/7EjBiV9EykKn4IAVqdTc1zHOlrpaJEkJSRcaMtBdRh/+88IJ8FTVNw
	Pzmx6fyyKF12jmsQ7AbcA1rf0+9vz+uOYRk3aPYr59LbkasuI8ALyVGq9nw==
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr5067574f8f.57.1797526808147;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 05/43] ceph: wake unmount when the last request is unregistered
Date: Thu, 17 Dec 2026 17:59:17 +0100
Message-ID: <20261217165956.2732454-6-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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

