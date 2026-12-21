Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839567;
	b=A3VQ5lWiisjacoycsUSHrS/el5qOO1lzEFVmltLUgS4j4ofA1oCRdgQJrIcLQUGPsOdm
	 /3RBLXBq4f6zDOR0FouO4J+wKuZX37Bt1U4BuaE0BuwJkKa1ttEVBweUwmyWMzFi5yyJ8
	 aA9Wsq9/SVwAU70HT34yiFSu5NUjICyLA0+aHKlUadINfW3uwdmwVne8AJ5VAZLlY1lv3
	 sNJZqJM+pkp1ozouyshBRCy3qDFJvxWxG5CmDvsUEcbVFj/n5Ap2Wb/+XHrt3g49dgc68
	 mS0lZ89w39U+ML5Wvk3JrUW3tinbNBL+dJcHGnzfkQAVgN6dVCyfaY6MIkSiPeDyqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
	b=e/P9Y2HJtxhitNtXmzYltVy/C1rHXqXTMupnci12xryhgbiCCB2o/Bsk1Tst65g28ooP
	 bDNTtuYUNAGJMISBkBqGqMvw9GiXxDkTMOWiG5N9QZXWRXaRtA+yeSmnpK5SaBePSfYtF
	 KUSMUuJO8Wz9/LLvfmmeqG41tryYQyzmQWtIrOI0Bz1Cj2ekCRs6g1bzLbuBknKZiavaK
	 /Vjony3BtZEVuCDNVVmCNFk+1ZAP2Ueun4I1LcYWSMLnr1b45YMTuyNH4JCpOjTMYumvy
	 YIGTUeVwOjH6FyRwcQkClby0qrSD+925KG6r/u8DGdqlqd7bRtdqf/KT1PERWXVGPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A319A60A3817
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A319A60A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=VZl3s7Ku
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1814001f8f.1
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839565; x=1798444365; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=VZl3s7Ku9SPfDjizHVP4omKwGe9l1RW/PdXFxqJuoL5OL0SQXo2yypswVI5z04kGc0
         wq8816tE4hAD4oF6s9UNSFbVdAzT8XXK2ZbCjPUQj3BElADmIF9t9ni2+xpDJi7sWz8T
         Jxlq67UqWYjOgtcS7sUtl1eN4cxv67uLoodzdjIf1j3bmJBZwgdKmDo9oA5RiMFPgD04
         HvAfW4YJmZoNBnVVOA+OvNqQTOT3MKeXdpI+2Ogj67coCXtl1EU1w3e5KglFzgMy8Li+
         4AxEzGThuJnMNHJAaeEYwJxav875eRZguJOnNxGuBO+W4md93ZU+SUXlpCbs0mQXWaVx
         HKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839565; x=1798444365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ks7CJMd78BiqzGVU6Qt7kZcucoHnpOKniKIZNGnc/EM=;
        b=opjZRAjheU2AApSClq5KHlZi0fvBHkU474fY8kgcLGXPSxXRw7EOfkKxeFhWa0oF86
         fZm/8YRDTwj5Y1+QA1jW/SPDcNF6bagpJL8eAAjOXVXuW2S5U7i24J0pQ3RVvoNFjaHV
         VpQNYSo4IePZ9GUGV4y/iKU8zkgemit3by0nWagmb+cPsAqURzbhFN5eywPZ4gUfJL5f
         av70bs8hfhUzSgxlgLPjHLNZZlJuXNX0ppmqcj5isj9PrW42dxMAxaaObISOdhJSxy4A
         zpXhIEPGvLhUKua646oPozLZ8W7tE9mNNU3ED7w2ecgO2mYP1ZW7ALDnDRn/BwnGTHHh
         PecA==
X-Forwarded-Encrypted: i=1; AL+hErERMt1nmdt94H42BAijQFdbyB2XPra52ZvD27CjI5jqul6iCpH6JNPYQfrrwStBVVQVlHPriokcBG/u@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ9tyrdg0+9udH7GWF0pxuib1XGkdDFPwHp5/FO7p8BtZJPzCc
	LUxyr3iPP9s7Oja2P6rxTAvRp8jl0EBIy77fRjGuwBkqDFOVK/Axwd9V0cqRyxTJ4qA=
X-Gm-Gg: AZFdTZcnfID+gw/ef9fqAbrHgk7fdOy95wuLvpZwIJ0nkzSDYAqVi1qLPNVe3E+Tu+i
	p+jdIA7a/hHDIABpoYbywIEFEoRZakhAR6pA9H2iSohy1H7F3YQKA2caYxoXnoqN8FpiuBaAtin
	epehCpLqpO2QieKxquZ44Nr0LB2tUmvh30gYX/Zh/V+Ea12tqYfGg5lB5x+YpsANCN1jniOg6N6
	EsRbyG0H/t+akfXhUgRO/TTXQhNLVJZil65zyTiY/hQEQS6vAj5nhsUvCZIzNLdYYhq7QzJtCsc
	U3XHji4NyCQzVIjjHims1MvZP+YR5WyAy04+ahqcevdXmPFfQqYtmJrIzJoxLqdkQwIZ29OoRzk
	JDWhL7vgWb50PJ0xGWrrQ/vV0T2SmZc7jr9jpsdoY2C04NaM7jE19/BxjOTgv2lhHIeEWNVLChz
	/TfailkcSo3JlvMU8gD3Ch96fwb2lVIo6xUxVvb89Fl0NLkei+1BHisV5cuvqHdWo2LT4EwMAWu
	BOUqLTPic/fPwSQAJkZyjChhkxqdPYzBTIvpy6E5/VCGv8uUH3ZsNR+BC4xjRLaXbRBOXVZkuxL
	y2KmDFMenvMeBL7O0rkt/ic4eHa1N3gn1aq7rBe5ecjRGLA69JLodI3LaKVf8TcaVeZlcWYQdy8
	mEuGrM1QnsTkShfCsP5n7WmnA23HI9hrOS5nGYrDzm64ndZBc+vM=
X-Received: by 2002:a05:6000:26c1:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4eee00d16edmr10025937f8f.6.1797839565098;
        Sun, 20 Dec 2026 23:52:45 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:44 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 27/64] ceph: ignore stale OPEN replies
Date: Mon, 21 Dec 2026 08:51:32 +0100
Message-ID: <20261221075220.308494-28-max.kellermann@ionos.com>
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

handle_session() marks the session open on any OPEN reply that is not
a duplicate, even if the session was unregistered, closed, rejected or
is restarting meanwhile, and wakes its requests.

Accept it only for a registered session that is opening, reconnecting
or closing, and check and change the state under mdsc->mutex, which
guards the state changes that don't take s_mutex.  The cap auths,
features and TTL are still updated before that.  A later patch relies
on this to admit caps again only after a valid OPEN reply.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 39688c5f22a2..b7a5697bfbcf 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4595,6 +4595,23 @@ static int __decode_session_metadata(void **p, void *end,
 	return -1;
 }
 
+/*
+ * Called under s_mutex and mdsc->mutex: whether an OPEN reply is
+ * expected, i.e. the session is registered and opening, reconnecting or
+ * closing.
+ */
+static bool __session_open_expected(struct ceph_mds_client *mdsc,
+				    struct ceph_mds_session *s)
+{
+	lockdep_assert_held(&s->s_mutex);
+	lockdep_assert_held(&mdsc->mutex);
+
+	return (s->s_state == CEPH_MDS_SESSION_OPENING ||
+		s->s_state == CEPH_MDS_SESSION_RECONNECTING ||
+		s->s_state == CEPH_MDS_SESSION_CLOSING) &&
+	       !__verify_registered_session(mdsc, s);
+}
+
 /*
  * handle a mds session control message
  */
@@ -4801,7 +4818,15 @@ static void handle_session(struct ceph_mds_session *session,
 			pr_notice_client(cl, "mds%d is already opened\n",
 					 session->s_mds);
 		} else {
+			mutex_lock(&mdsc->mutex);
+			if (!__session_open_expected(mdsc, session)) {
+				mutex_unlock(&mdsc->mutex);
+				doutc(cl, "mds%d stale open ignored\n",
+				      session->s_mds);
+				break;
+			}
 			session->s_state = CEPH_MDS_SESSION_OPEN;
+			mutex_unlock(&mdsc->mutex);
 			renewed_caps(mdsc, session, 0);
 			if (test_bit(CEPHFS_FEATURE_METRIC_COLLECT,
 				     &session->s_features))
-- 
2.53.0

