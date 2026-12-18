Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596769;
	b=a8ORROXTQA5j2JCVdg4wbuMjSpXX/u1EgoCWiefB7LOti27SD+YhKJnYKDtvy2vtO/Z+
	 xb5oP7nGYqxujyBIbW4idNKxmfSisbndUw9jRAIQ4J6GkuxKJv/YmCye00ad8WTPAIXd+
	 ql53ZEgUoMQ/V1k+ItpGQlqjfidldrSvhZS0Yz0vaQiaIPDBm7FYzfME2hthvludnqX8Z
	 c9vh36nnd8xWy4cBWZAPWLWBxn1cjURtFlVzKcTXVzbs3QGScCDjKT28/39fH3NFMPSgU
	 lvGI1hDqakQkJCUJ1z+UFcOvEJupyZX6erGSrM8PP5sC4cVgGwIQ7loHlnX85FgeL3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
	b=k+KmoP8dcKZEPzK5XI9VUblYwbG2NijCYP9/V3+9vxHbIquUoG+U8P1EI5rN+eNY+YgT
	 oSms0fzVYugDuiIP1tzTT8SbxasrjI1Hd+F3IVIvkqOwTGtd29Zug99rBBho1TFfXokXs
	 mquznRs2e85rHwjqyND9ljjQF1zvuqjHcjdSNA3/RwaIwaKoDC2fg++xnxsgE+QVNqvJi
	 FqFmZaaZHBQgBRx2H/15KcDNL6Zp80NxtHZExp/1SmdeXtCi1dbbE2VqqUvLbJfpGCSlm
	 dyK4KzRtVJLO0WESXtAufNykzWSgibGfv2wugO1jRmQm+JMYphPM9PDsrURynv9O55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7EE9606A336
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7EE9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLPlJCQw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13879615e9.3
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596767; x=1798201567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=MLPlJCQwoT1PvZLyc1//YGD5Yy53I+mqqjK5n6XNe3su3PppUOKTxYeh0VUuO/ISnv
         wu/h1z2+eVUTZSeJMZobWqGWJReGkklU35ZTx4t3Lw/fCMbpeVqJQ1Qv9leuDTSD+HXP
         aCZON0Yti90wddj9G5b20Lsx16G3hH51lGdbxfcN0yeIZytWOV/ejsWCnQS7aD5X+30l
         q9eje7sPo+3UlNRMQTcZnLJpeK7q3p9MHDa1w+DOjL1J1uEUbneb+7CoB5zQ4H2Dr4t+
         AG9wJLDht/Mn58iXj6lEPtftIH0/3YqOe3N3/7KXLF535uojE/zwCtC4ah80jHo5Mlmz
         VzHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596767; x=1798201567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y50cjeBhwUAfztDk3eGI/526d1MkbhY1MNqIq9P5erk=;
        b=mWo6qv+o/BO++JA8oAC0UiscUv24BCLd//RJtEpo9p6Her0Ob4uGFIPZ1YWs9dSbh2
         nwtQm+Q3E+p4zQAdrIjvMguvMGBLyJkfVoJHfimNdBslsWqYN4UV9AjXD8i5pxEHQsag
         vpt4OSBturDB2ue5xHMSXvafdWNG33GgxC2FjicyiZgz5ikuleTZc3kDo8JqD1pwzrJx
         tpGwO/y/9wORzqbKOkyIDle6ie4jBgsJP8iAWOV+6uCVnqTaVdGOT9aAL9q5J+4U/n8G
         1swffTShOdqKgHgB7/PVuW1Mpeup3bkOACoA6zp+b/B3pkmt4+jlvkiG1u/9fNufajb7
         hMuQ==
X-Forwarded-Encrypted: i=1; AL+hErHKXaxD9JBdKryiv3C0ufLrubh/V06msjnwC+iQSgzRZlngs2cXX1GD3k3c9WmGtTVAHewym6/JT0gs@vger.kernel.org
X-Gm-Message-State: AB4q+uGlVoTzKBPCn83FMsJw9NcrZ6sAWU48fs/hCX7s6mX3ALeBCs6J
	4qNMpDpMkbevI979QA/MB50SDqeQZCAnh66KijI4yGqhjoUizB57MAkiRCoSjipc9nY=
X-Gm-Gg: AZFdTZdeURp4zHbAgIJbyGLGHkgB2DwaTGJ+B2uI6bCiIQPirSqvYs8Qaryvu838b/I
	dKiBjnrwRhduZ9Ys2ncuB61o9av8UceMrHvaja7cF+NMiW6Gx+eHq2Ouw9x2XEEWsAdOXIHU51d
	hWILEcZlSrjLRN3YCbFS36ixw2KoUv/pgokThmgmXGgAC63DquMrCjgiuTqpZBA+Vgl/GdcNDE/
	mI/dPmjymGFx030kbcDtXwBjQWQDYtX7arokirlBCtVQSzqvMvLVpCBbbDM2jB9PmlHHbDIEItq
	MIzjTOoZuzIrpUX6g5UEPV2dYAUBsiAIGysZG77kYLrdHGQ+zByBIcryH1vVT0FFKsJCqj+wOmb
	g+yt/inAEz3+Jjk+QMe5eFKvykMMS9ptqFBeaJk0l5i/hA4R+eQxm4tx4QZRvW35GjqG881g/ry
	AINiXySABkffQ1jJKENAHl/Rbs7uvYLvlPc8+fHaJrZ5ToHTyag5us6R7LXaP9mgfVDwy20cDOF
	wuAT2zsy0eXA/05jMpNYoncBaLmRnF1BJNAZ5U5h6uAJ2KjC+P12ItLiHXJX2YGMCwoxE88CgZP
	DVqmONspJqo9UxcQHQFfIN7Xc1ZvLkAybvHFLoKWMAzDkJjy/VfYy3Li3pdngsdLpIVmAcQvxBW
	skVLruFFkfjUaWAT9b0YzL1GC4VOFfDB8mUtaFG7KxM3N/5xpNKg=
X-Received: by 2002:a05:600c:37c9:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bd9e0ddc26mr79389485e9.28.1797596767176;
        Fri, 18 Dec 2026 04:26:07 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 48/51] ceph: check the trace length of snap messages
Date: Fri, 18 Dec 2026 13:25:22 +0100
Message-ID: <20261218122526.3429257-49-max.kellermann@ionos.com>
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

ceph_handle_snap() ignores the trace length in the message header and
parses realm records up to the end of the message.  A message that is
cut short between two realm records is therefore applied in part
without an error, e.g. without the realms of some ancestors, and the
client is not fenced.

Check that the trace fills the rest of the message, as the MDS encodes
it (its own decoder asserts this), and fence the client if not.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 6cc3806aa401..9df597f16bf2 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1044,7 +1044,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	int mds = session->s_mds;
 	u64 split;
 	int op;
-	int trace_len;
+	u32 trace_len;
 	struct ceph_snap_realm *realm = NULL;
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
@@ -1070,7 +1070,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	trace_len = le32_to_cpu(h->trace_len);
 	p += sizeof(*h);
 
-	doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
+	doutc(cl, "from mds%d op %s split %llx tracelen %u\n", mds,
 	      ceph_snap_op_name(op), split, trace_len);
 
 	/*
@@ -1086,6 +1086,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	/* the trace fills the rest of the message */
+	if (trace_len != e - p)
+		goto bad_lists;
+
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
-- 
2.53.0

