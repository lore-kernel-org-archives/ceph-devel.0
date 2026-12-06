Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590563;
	b=KzfaDoey+cecGCjTPnFk2GuTdAnldp5osJoLbEJGIoyN5FIlmDaEW8s4Y0wevm75/O72
	 qnnTGCa30VVsdmJsDB8dgOUM3nDYSwoShes83+SmpHQ/5j/wGD1hLmSy+283Bc53aPVVB
	 xSVJOSIMhjMbTqiBBv5Wl/2asVdgSfGqiGcqVI7Tv4fzA9v8DW/b6saXgM1duuupP4O+E
	 FMOvYZG8/33USMAnQFTFiSYPADr0S/HSDYc9y8+MyfnTkpVwFtkUkNEoVvBzBwE+84bjS
	 q59QmUi35miQeUCxa4I6n+gNXTD/s3dwavhh9YrN3la8l/bsAaMEylmb7ZywHPewY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IfsnyNllERLsFJMxxLqqaTxCwTwB4RWjrDJ4P/d510I=;
	b=l2Nd3uMLFonpn25XkMUizmkhacLpSb7pZv3wIHrYcnMImbczPPnIUfQdzqaEQtpuj2aL
	 o2FKS1NUYR7/9N/M4eTkmkSah8ZA8s1buWlGSAfl+xj+qrEHDTQEDs1xJ7NUKMpMi1n2J
	 /uAYNfaAfh+1cF/uToxqwVwzkW91q9lXbTHN0MYcVKsnQv3/Ex4L21o0uOmOHfZ58trw0
	 wH1ZuQDBFr03ysf1ZG0BPf6zr8+Ud7h/Cra5H84ES5MpYp4Vt31IKklCH2qxHfw4JD1MU
	 vYlbCHL5tvN7GWD4lSKgttz4G/L8zS4+l0SWdpHicRAAG/f74STVTQMtav+7cjuWWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rJ+XB//i";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD808606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD808606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJ+XB//i
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so3764081eec.1
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590562; x=1797195362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfsnyNllERLsFJMxxLqqaTxCwTwB4RWjrDJ4P/d510I=;
        b=rJ+XB//i9R0DW1NF/oDdnl3S4PiWK6BS6ceAzg2rUwjbtRZqfNWuoZgfu8JD7OAAPZ
         vW+n8J57ecncGrVLJoW73lCB7urd32mD6WCSU2zOPsLgcvFf5T+Qkq4rSYBoez+obD31
         X8aea/01EkQuBZ6SAo/S8U5gWsWM/owx8W1cWPY/Sv+rVKTfnl5MUYoquAhagiJFRM/5
         GbIJDNedxD77Gj7tTdUeHscugslB9C7ENIfn4O+pt4hCDhuN33kCJTD3lufRjt00yB5Y
         8ZWi/LtZpmt5IFKfr2EuUrKgqlF8smKP/cgA9Qj5xMGXN1fHHOFj6vrPVRda0bqMVeNL
         gd3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590562; x=1797195362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IfsnyNllERLsFJMxxLqqaTxCwTwB4RWjrDJ4P/d510I=;
        b=M8d3dIDjmhrw3IWIFCV1LPQQwXgv6OgtxER7sj3Zf6CtEDjgSqFuRh8GKry2kSvVeH
         suKZqCRreX+ke7vEPAUy+QMSVm0Ijf54k/Nj1AlC/qhaXbSBlyvGfp6x3GGDeGIqe6e7
         6JNhUPWHb0QKej3DlzIZSsPPd7NVboKp454g+fW/T1FSrTqp8rzfhvUqMnWGMQrwA+5+
         qVtQvpGNHWRH4zPZEsYFgcMdxjtvPJQf6IcxY74p8ukDdFArLTleNZ6e0RaUoEhWUBCF
         OaCYHXC2ZN8MLslJ7MhiF7Ll+eobUa4rut5NJ3EmZwO2rP3tiHbASDUkyC1q1YIPXgrU
         htWA==
X-Forwarded-Encrypted: i=1; AL+hErHNut6wqcQHAyJx2isjJPyv1ZYKjQXt4qzj4R8nXVpv/gNpiJX+QPuS2q1UdYE/S597H+Ysnasydjph@vger.kernel.org
X-Gm-Message-State: AB4q+uEd0M/+DeVbOeaEUy/H3CxPNFrGg4zaoaEzPks55m6pvysCsOQA
	okMnMMuNkxSgr1yqD2YhSAc0JOoqIIfuHSeF69N3PNZuEUNQoI0T+6JL8piBfxsf
X-Gm-Gg: AZFdTZflB95aDsrqtpTB4V7mBAowyj/JmLzqwVGHUTpZeTQGUYsnvDJqB4plDFU8LOm
	SljB5022L+ra41y1g/eQ/IHhYLrDg/ng/eCvfIk9Wfe68BSYUpqKFno3Ydz94f3TwGD/8aRuHtJ
	k8pG3egMgScJCPZm5dcisonlBAXmLQc/agQzXJbre5mUJA4HC3gB/X3I43ZyJF3M4yTGpWBOmzW
	+7qr2jpJzHJ2zIeqi1k/enO4kK4NGb8+6hd5aV/9QZuCFDamCW6HYuQHMivfcgXP+afrqWIgTfs
	GA5LInznwQx23C6H+UlNRtL4Y7lES4iP5Aos7iehg93EovgULW5PSQj0OESAdIIN9EmtYYX4+u/
	qXtE+nN0QIZwu3Ev0gph2dF6BF7J60R7HxnuwvYPi/V4RPdLCyUSMtVvxOce6IiytwMyKopeo5h
	foi4Sq+lOkU4p5Ihr8oOdn9W6dG4LAgUrRvqqa0jIzReJ7IN4g9etFCmr4sL1Whrtr8p4E7Pje8
	9Pt8UVFR6nAHchd8UV79aTCbBDdYBt3DPs/ENDmXLxFjHVXUBM1Gg2BhpI6TbATYxJiQZ5T2tip
	Drn32Tw6jgOj7Wm9cLHi0oRoWg8z8weqVpZEwzN/AykSsySg44OC29M=
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id 5a478bee46e88-38752139bf8mr10843922eec.9.1796590561834;
        Sun, 06 Dec 2026 12:56:01 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm38011848eec.14.2026.12.06.12.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:01 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 4/4] ceph: ensure CEPH_CAP_PIN stays set on incoming cap updates
Date: Mon,  7 Dec 2026 04:55:49 +0800
Message-ID: <20261206205549.1573571-5-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205549.1573571-1-zong.carry@gmail.com>
References: <20261206205549.1573571-1-zong.carry@gmail.com>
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

handle_cap_grant() accepts grant->caps directly from the MDS without
checking that CEPH_CAP_PIN is set.  If a malicious or corrupt MDS sends
a cap grant or revoke with CEPH_CAP_PIN cleared, the revocation branch
updates cap->issued = newcaps (dropping PIN) while cap->implemented
still keeps PIN via cap->implemented |= newcaps.

When ceph_check_caps() subsequently enters __prep_cap(), it computes:

  revoking = cap->implemented & ~cap->issued;
  retain &= ~revoking;
  BUG_ON((retain & CEPH_CAP_PIN) == 0);

Because CEPH_CAP_PIN is now in revoking, retain loses CEPH_CAP_PIN and
the client crashes with an invalid-opcode Oops.  ceph_add_cap() has the
same gap if an incoming cap record omits CEPH_CAP_PIN on an existing
cap.

Reproduced against an unpatched v7.4-rc5-gd14d00a5fea1 (clean
untainted boot, KASAN) using a protocol proxy that replaces an MDS
CLIENT_CAPS grant with CEPH_CAP_PIN cleared:

  kernel BUG at fs/ceph/caps.c:1524!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:__prep_cap+0x13a2/0x1780
  Call Trace:
   ceph_check_caps+0xb41/0x19c0
   check_delayed_caps_list+0x162/0x3e0
   ceph_check_delayed_caps+0x107/0x1b0
   delayed_work+0x4ad/0x930

Enforce CEPH_CAP_PIN in both handle_cap_grant() and ceph_add_cap(),
logging a rate-limited warning if the MDS omits it.

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: a8599bd821d0 ("ceph: capability management")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/ceph/caps.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 3527e56a4a06..35ff41b673db 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -704,6 +704,14 @@ void ceph_add_cap(struct inode *inode,
 	      ceph_vinop(inode), session->s_mds, cap_id,
 	      ceph_cap_string(issued), seq);
 
+	if (unlikely(!(issued & CEPH_CAP_PIN))) {
+		pr_warn_ratelimited_client(cl,
+					   "mds%d issued caps %s without PIN on %llx.%llx\n",
+					   mds, ceph_cap_string(issued),
+					   ceph_vinop(inode));
+		issued |= CEPH_CAP_PIN;
+	}
+
 	gen = atomic_read(&session->s_cap_gen);
 
 	cap = __get_cap_for_mds(ci, mds);
@@ -3766,6 +3774,20 @@ static void handle_cap_grant(struct inode *inode,
 	bool revoke_wait = false;
 	int flags = 0;
 
+	/*
+	 * A live cap must always retain CEPH_CAP_PIN; clearing it from
+	 * cap->issued while cap->implemented still holds it makes
+	 * __prep_cap() strip PIN from retain and hit BUG_ON().
+	 */
+	if (unlikely(!(newcaps & CEPH_CAP_PIN))) {
+		pr_warn_ratelimited_client(cl,
+					   "mds%d cap grant %s without PIN on %llx.%llx\n",
+					   session->s_mds,
+					   ceph_cap_string(newcaps),
+					   ceph_vinop(inode));
+		newcaps |= CEPH_CAP_PIN;
+	}
+
 	/*
 	 * If there is at least one crypto block then we'll trust
 	 * fscrypt_file_size. If the real length of the file is 0, then
-- 
2.49.0

