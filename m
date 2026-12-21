Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839561;
	b=TzDZbhR0OssHR0HtaA0BW9n77VuHn7gseEBvCZpE9dYPUxnLAo1oXgwW/fcadbJXDObT
	 PLzUY/wqCl7z6Q3+ezpai0m/MCkHLbIIuoU7dfsI2br5AwBlUiNohxZ86ke512a99/Gfl
	 NXl45p1HuYbxa5du0kBHY63wBHxem57KvjxBaf26YOFKfEtR7UuWNaYWzb7J4IiIeB2IV
	 axY1MdCMgD6OL2KHOh/nwkOHw3m/7ggnCrfs/aIcu6kXdp8S+J+gOtUPs/xrHHyoTz+WD
	 NxTzNrPix2QJPArTJQevnFZFPbjS/2BCxtzVcXdp3vCD0FtAuPnLrHWg6WboeONBAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
	b=fobGUDWVE1aAoBL0GbgwMzJKAcpSnItSm9x7Dicbz/BtQL37FzWPMWtT9/1mfyHz7+3E
	 OaeDZ4mzOelchnIsyldzlK7u3fHudm5qsUz8o9rAA4TwW9NkYlNQ3RtdoeZ0r/kveqTt4
	 sQWznjenQSXV6IxZb4TroUvnJnkojL/wSSVx5SXR3ZO/LYtyyZWgieIl6/ihQXLuteLWs
	 Db8E6yP6spuDbEhr48RCX8FgJNl+EvBxrca4vsGbMtXdGdoS5FmUYtY/SryBLQUkkrVHq
	 J9YlQwZlonF5ktOxB2OrtxJOIab4BGOtaAUvLXefT11t2BPK82PTYr6S1vb7yTzzDhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Xq4fAPX/";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B35606BD7C
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B35606BD7C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Xq4fAPX/
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so38408645e9.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839560; x=1798444360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=Xq4fAPX/993ufnUaLPvgX/RQ/cZnVL50Ab5mR+ugjzHvnSEKDoJ8sh/sZtgJ0yNrYn
         PO8V0DbQ2cFlYHzoYB45C33Q/RwIbdm4Z3z20F/fYrNCo8R09StVYSBq3SRQUT0I6oVo
         wPIxXJJ2OWRX5O7TMvJlTvjo3iNoSku0ivInczpe2v264ZF74izqxs+Z+gzght9F4E1l
         BB/JT41NXbt5ujoC1uJjsXlZjVj+FxzAGmMin/jVDvOSwrIJ6cmP3L5AYia9Wx0Qw/6v
         VD6t6aoONsA18pNhjcCyaaSn6flh2ji5d6jMh3vZbut0kWm0FB2zp7T7b0JA/V90wkyl
         1CKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839560; x=1798444360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Amoc1F/LwrnxKnSaWjgOUM0CE8cGOtCrJJoR6Ae6OHo=;
        b=K4HlUw2eUT/JAf3UFCcf5V07ZzXa9P0fc6faDIfJ2PGZYh0cX2VO4gt8huR1CEt4dZ
         3cgrxrilAshM5UCWSptTlX1Xg3NMIkIHICNZCoVfgNcP/yWkoT7/GObNqkEUEf76N3Pl
         sjBIrOnBojDXi9Cn+cBX9g7wlpJcbNRbwWZ1mAeUOhhGJKzyEHxQlpJsFdRqkA4HEgHQ
         OS7Swwuln+2XUd5qhdD6Vwh1Eev8PmTgNPBBIpLtkxe7k8puecoBxV5nauHpqvvAc9dw
         ASF6uDTuUZkiP6+aULJ+K25b1ThhDcJZh+5nNtL5Cq1PKqvCcU8CdZSJvsW0ORDXSVq3
         ALbA==
X-Forwarded-Encrypted: i=1; AL+hErHrhhrpAlG5PEI9c1/ATasUsSyag9DbVA+oSl1HHHDnlUdBPIU3DHr9/XkUHzB5N3R68nSyp3yug/r8@vger.kernel.org
X-Gm-Message-State: AB4q+uFFrfKQ9oMyvazYZnKkDxVbOr9Wig+eXSFf0tOvkY7mPLEN1Ob/
	SAYzyhFgAzb1PHDdyYo9fRgbrBKNDjOJ4O5p9E21AJrVdS9+S/O9ztnWDWWmgpRW7k8=
X-Gm-Gg: AZFdTZep33GCuSmC9cUF12M8Uda9pLxWATv2S3yYHVgTY1k1z1H9kgpAuzOtRglrZbf
	wlZ13LqikbHOzXtmKI61RJ9WBh4BeXUsk5pI14CVycR5wuTS6pTsg20DgtFixFKFHFTx9oABhvw
	A/ccfxH4zwIoqaFqSSAZw3QmM1732+R5zkk4rZWw5SPX4ca07cVISpZWS95sxizGQ5JrFKwWl41
	a7dvOsT3NRFAurwFRrlSp454B0aolNa5eFOiP7FZh70RP2lMHzRDu5Ue3AVsT7qcATWGBN6oVj+
	ehBCAgfQZGq/Clnzo3kaJEqQhL70MtaYI5qYHd0eFUEo7IA5/rw69z2O0laeeIDMcNEOv3oNVvS
	F7LhqsMpTw+1dfCZMQkQSJ/HvohcEoRkzQS2jqpbBhKdOlzZM03aCkanUQU34zUC7/flPxd2Y2N
	GHBvcCOZMzP3bjgEBvZhH4k43/ZtVC7dhIAL0+oTcmyCXwBpIsd22ave5QBnKmTn/EprzIP4PSW
	xLYNaQOKm3+Jv1klcB06NbtFJnzFXzIeOqrKu+luH1LEwffRlTQYxEz+0lmChoHa5OEgElCeUPq
	S/NB/eobaoCUT0zIA5ZUK3sf2cxeEezptVSKjOD1QKlwjNDDC7lrXMnGcE1TlVhnv9nhG12d5V6
	zAxbsHYMpxmx5DfzrkpHwt/aJsY3Kmy+QaG85onLRc4qaSEnRjik=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr100501305e9.17.1797839559880;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 20/64] ceph: don't replay aborted requests
Date: Mon, 21 Dec 2026 08:51:25 +0100
Message-ID: <20261221075220.308494-21-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
index 489cdc3d1ad6..5a0ccfe6f802 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4930,6 +4930,11 @@ static void replay_unsafe_requests(struct ceph_mds_client *mdsc,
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

