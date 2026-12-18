Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596748;
	b=p5p5r8+oQh3eJKeYn/nht2tfEUogphZsCFPum+RKsWZBb3V6c7wH8GY8gENApTC+Nhbo
	 o/i2WfyDXTHl5zG18dyrSMnL8O7wGNN/vuW+nJYEfZzDv4dfqKMEv8+x7BgbK6ZPm+2Ql
	 tU3N/diKMO7KbMAzcOCUuk0ZAcTTUMhw3tdwbNLCT1OsAb2qsqqHdC+TXWlTqi48XnmwU
	 qKdjSnDRW0HVb/UY1fsCk1Y7H2h0rHvputwDHxKaue+p60r8nuUSv/BIZlIOypqJFa++b
	 B3ZEQgAXlPhf1g9zFtl4B+7ki5sjLlbbx9smHfJoB6VjoguSUCsr4YQSXSyhwVT5xnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
	b=OI//GnQ48tk8Z6774A9eKjbesOLHxV9Gx3D8pe0tUjfZax684NeJYQwzr2KGKWCOR1uj
	 p98Npk1I5avlQ2kFx2PkPdvHusjGYQhPnu8twofh4SisRQBjKe5t2EKNGUjQnjjSPnMWP
	 UM/nh1M1FFK0i+/HVpMJr5vGlU6tqScJrAyE//dedcQvQoFN8xzJnvRE3z4HA1L2hGpQJ
	 EV2uUpgaXwCn5PXNVjNs8K8sskLzKrIw1OtsntBJ8SOxN6nhS5h4XyQx7P8bQBdn1kye7
	 vw19IfRQefqGNkbhj7Zs+w2BBWSn3uM0Q1sZA/47bCRPlJK3JzNJWxe68HuhXURssKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6496606A698
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6496606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FKiUsq0k
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12400985e9.0
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596746; x=1798201546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=FKiUsq0kk8bMBu4s36DKd2QyN3pk9REJ9VIdLX0lrYPN3E/xTyrLh0ZsFlgRRVNwFt
         FN6XmGFv9A97GRb1ijha7PRjpHa4QGUrzv/vsss4ubv9pFEyBQDXyiKiLglcdSCBiRy4
         CG/I+9ggznXMY72xrlqw/yx0AnUtiNUBUG7z3kWBMJuTnr+ympC6pgU4ZXNS163G0Gq2
         GnCxQWGJWJdxBq1fb25LLprNTO6yIEEMJ5FIEzukTsUG3ao9/L8BBaTGBvwnBHLStwA6
         /VceYHG4alXwTAu0RWh6XlJvsHg83Eb9/PovXBx8Tk7Z21PY5jnvqTubr1jwDntDNJG+
         5zDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596746; x=1798201546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6vP+LrvSIDgEIYWdbhVG8CACQ84BOYYWSAjsyEIUKM=;
        b=jivoHJNIktOPrwJXd/dmyK//NBrBdu9GA/5DB/UlWTXbTznRKOPQWAFABLXGiSISCx
         ABoWyd3dFrSufu6nkR2uyAsbHHlKCRFXM3ZwPMHB/i6OiiDpn95kNeOPEBbB2gmZYE1S
         XcbrGBA7xA9KiFBG6WF29DAzgt/301iXh1pl7+PYIVhoZYYF6Ii7+j9J5KCZvTYJTj5U
         UC4bdGcAO7wSma0TGoQ5HSebOdEO+rsdAexI4PDjln607Nv1+0cGjZhJKQWCGNDQY0Yi
         iCMcs+JZczyDn8PJ1PAdH6D+0rDkKKkHry0dS/S4hRijC2xUwkZpfk1FJrXHWhZ/92Ck
         2wBQ==
X-Forwarded-Encrypted: i=1; AL+hErF2DIzJ/kCK2mt5nKkuX4JSTTUWo6V+A++gGXNHMMVU693xNuHAyCltnXofRCspB4tfACv48lWnswPv@vger.kernel.org
X-Gm-Message-State: AB4q+uFAQKlUmBb5RREH/ioLrN6ZjwQU+sWUIIQ+KXgvYiVlOgPXjumF
	dz2vLzK1pko0DNBH0DLGZxCbmeqPGMJEmOq/Cbv2HLqqigKLb7irWgooT9Wv0xQU8uw=
X-Gm-Gg: AZFdTZcYKmKxP+nL9Ud+YZfqD17ei86FPjxWS1Pd4dFPOi723xXlzMXOqHTxPHoY6+v
	Wew5iFbzGUSL9IvNIyD9bJog90w9SisaT3xMMd4VoaA+UVNazaUw0W2q5h05UAVR52slJAF3Oay
	FpSbdNfokkmIVFdDnS7s8ip27TrI1HW1T3I4DRnCEYV6ncqz8oMfEMf/u/pPYJbMoqmKBXJy8YB
	sSuMZX94zEZjM0q5APWFY1ftEJoBEjKzPccExsGvR9xJwOHhe4p8f7NsJ7mji4BA0mYBr4YR11K
	mq5dYN15Gf56hCxaQxqrolhKaqUXRHO/4+oXo0ru0qIXmc/A6Dq/xLzjRhd7tKvUSwYagBu00d8
	UWjiVKhjOxQEo44t4yHnxAOU5uujTQK3Hl/rpInXvvZZ4shPjMiDwqHwVQvGlGmCRXrxDdHqS/u
	wuu5cho8I7Nv9UNKjMF7FDhfK9l7NoS1yGKuMEF/jLLhmrdN6Wn0e6NOs+wiBDPRxn/NIv8bQoG
	A1VeY9U/QJj6h2Cz9dWyT7e5ujqNCVBXE88WaR/AmDYQUWJCtaWfAHQhMdW/h4YHUBhF4m/Cvuz
	YQFQ5gq66azsJtS6LyMt8+L232A5o+4yxFcttB8sxSpp+AJSjLCHr3k0hExRXQZqfWqWsyRtWef
	B6BACxVHTR6K+gojTdn3eRu7iL4EW7hKwI9gh2XqY+v4zz0wMSUg=
X-Received: by 2002:a05:600c:3107:b0:4bd:971f:b858 with SMTP id 5b1f17b1804b1-4bd9e0dd1a2mr94076515e9.26.1797596745995;
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:45 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 17/51] ceph: don't replay aborted requests
Date: Fri, 18 Dec 2026 13:24:51 +0100
Message-ID: <20261218122526.3429257-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

When an MDS reconnects, replay_unsafe_requests() also resends the
requests that were sent but got no reply, and rebuilds their messages.
An aborted request may be among them, whose caller has already
returned and released the parent directory lock.  With
CEPH_MDS_R_PARENT_LOCKED still set, build_dentry_path() and
ceph_encode_dentry_release() then use the dentry name without that
lock, and a concurrent rename may change or free it.

Unregister aborted requests instead, as __do_request() does.

Fixes: 3de22be67713 ("ceph: re-send requests when MDS enters reconnecting stage")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e8d8a8c7afb..a8cc14dd1033 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4919,6 +4919,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
 			continue;
 		if (req->r_session->s_mds != session->s_mds)
 			continue;
+		/* its caller may no longer lock the names in the message */
+		if (test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
+			__unregister_request(mdsc, req);
+			continue;
+		}
 
 		ceph_mdsc_release_dir_caps_async(req);
 
-- 
2.53.0

