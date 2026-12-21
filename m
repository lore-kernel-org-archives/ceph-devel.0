Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839592;
	b=VUaS3Hw86TXI8+OZf8iJSAi5KS3N8Pd8db+R5ULKV+RR4cU9utzH2buji4TXt4JrBFgc
	 fmtBOgM4vvghIxWeQnLmkw2NUOf80y3Q8mtbBSW1EnzL5pWtWZUuNrmg0XpJ4P1CCad8s
	 M5NHA7HpDJeYVK50Mlj1lTiE8iQG/v2QRRZS+AEZFZlYO5lA4/wjXDdfKr4dwF9SyB+No
	 MEUlUfc+UpBFzHv808O5ZdX+lAxKn8tiRZzK0kEt+nsr+wJT+tZ9bWtQnVtdPsRiByJFY
	 igxqTL4ITkqqnB6juxOJIKHcbEJkcUESFovSpLV350SeILsqFscz9H29Y0e8GSCzrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
	b=NtqlXqzkTwzE6Z29CvDWzWfWcZlT1eV+Okvc9WxkTkdExpBVYvmYVUnE5vP5UIr99aOh
	 N6gmi7/nz2SyFqExBsYREoBzX45GYvlGQl+iPxQ/O08CYiNMWCn461XtYCj/6jrcWf2di
	 7lOYqULofeJ1QmC0iIbo1t2jCbzcC9oB4zIRHUBaj685YLVxoVmmXLy9HKMTfJni6LmoH
	 EqSXcJejnpXDfJVxlWS9Nx99sfnNV1zfUY5hSrnZoRB1flWVbsgVQscVLNz4cDEbnRBfS
	 sR5TXfTd0PCJF4sfsIsirmthrGdq8b7zjSNgYp2vd1FFZ4J59Rx2yVND+de/huxt3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E092F6076B74
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E092F6076B74
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MLtpI5z1
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso471548f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839590; x=1798444390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=MLtpI5z1QIfoN/l+bqBFEq094tsebzEBNZzmn88hN7ogmO0N9ALQ5FRjHHzr4go9zM
         MA3XKZ+Y9fk+/kkFqUWa4nLMsqHJ67q2Ln8IkxpsWJNo1yepHvNBWo1iNqy+y1pfpdpy
         nWpug7JjEnoUbRYAH7zZLWycyEZsJFwMqq9erayOR5JsRFGh67ZoWxPG0iF2Kth4HvAj
         bvlZpI6lZsFZ4OMaRZ8AcRZYOd5F1QJ6cHdcsjEGJiSkUASzJ7DidHcOONoWWLw9xm7H
         wJklaPnpiHqyDfWReAe8HkQR38kNWGhW3pidfEMaFZRehrbXAN+8iFsH2QOekzpXJ40Q
         42vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839590; x=1798444390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zWa1YVa0x/LEo7klWov8Rd96lS5igd5ugz2usgtVyaU=;
        b=tnMwrpRaB9XdzI1hOYE1iVyS76EkCpBp2NC0+Irk039+xvGesaeLzC3FVMGdGp4puS
         OrfP5MCZTwP28fUnRMmajFKy8wXWvCD/vEh7ieldT0RS3vsmiaXypg/3okAWkH0yFLYH
         zm87lT1VQx2V3eBOkYKpw28sEUVqqL6Ao1uKoXA62Z61Hi8/xNaWJqSQFHx93qhT+J+G
         kjaaPGhuRlNmXhJrMU4Oym05qu2Z0gAGp5UEDxCzTYWSSOxykUoz57K95yjvkIcPEqde
         swIIDKT59ECAb+0gmussJN1T0mHTVVBDyo6sMgtsFoaAIKcxjcuLVoGamxUKFWowEmtW
         MU5A==
X-Forwarded-Encrypted: i=1; AL+hErGUlEYsCJHmmcAmNaPevCQblV87aFe27Nodt1Ih1BOKbTG3DH3FtLBZspJiKC+SH3dokSOvpAFSwJhm@vger.kernel.org
X-Gm-Message-State: AB4q+uGtznV+I+/FIVpTURzoEu682o8iEGWn84kI8y+bz+7vljisU4gf
	kxQllM9CAhWaMC13bRcxwY9nzyXJhd3DE8bqGKxqstn2HWyQ4BpOxjbBxAZ8qggChtI=
X-Gm-Gg: AZFdTZe9q+FpfwzVp6DmcorUAiFshPuJeCVhBL6G+zQegEO3B3yHyFayzt7YdNsIivk
	vr19dJNEQr0iNd10Ua9Vm7GtMxJIkp7VRauLAhYppwe83wcABBdg1esgDL8g2mDwBd/N39KrXgT
	b+ZZOPLgznsT+2PbrFSs/dfjMZU0Rxxa7hSVoB/GAd2XppYGZMwrx5keHmAdlRotgaATQRCzbs5
	gOuxhWT3AnCoLW1axVm4+pWb/aX/5iX+/K9K8VSXmPgoTpSoDaQdZCca3eF93J0hof1tMPncYGT
	pFDka2omlJ9e8wKs0sQsgzGRwSS3htFj9sWHTtigcx6/s4sqGjsx0q39TRy7pCFBptQAfnrt6lF
	jv6QAujeHfLjnRFxaud+HjUD3XOahBneYSlo8+lcpio1Fw2DLf5vD8Ofos/TtAG4U4zMwIpVQjX
	MdL3gvL6i+APd2Cljrk+FFfAXLxpah9IRUwEoiaqXqiSRgp7rH10nXX0Gkze2Vfe3Nyz7xk4uVS
	60wrzjCFzabLcCQS6BNhQt18Y5bg6otkR5BIMTmphU10K9hXJT2N82k3My6Y6GqFjI1Ja6aoO/d
	q+FToh+rXjW/6iZ2/YD3VG0pHZfqrQV5XtOJlMmDzPfl+cHvqXa7UU+CxP4lcSEFHZb4gTk+6tk
	+P015bduHKjnfFiV4JNsrKyHqYmyWzimTRNAp00AzCs4wee2qhSMV7f+PaPDmiHo8i6xY5y8=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr74893805e9.1.1797839590383;
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 63/64] ceph: put the split realm if the snap trace is bad
Date: Mon, 21 Dec 2026 08:52:08 +0100
Message-ID: <20261221075220.308494-64-max.kellermann@ionos.com>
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

For a SPLIT, ceph_handle_snap() holds a reference on the new realm
until the snap trace has been applied.  If ceph_update_snap_trace()
fails, it jumps to "bad" and leaks that reference.

Put it on that path, too.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/snap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index a8288f2a49c4..9e8823c1b5f3 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1183,6 +1183,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (ceph_update_snap_trace(mdsc, p, e,
 				   op == CEPH_SNAP_OP_DESTROY,
 				   NULL)) {
+		if (op == CEPH_SNAP_OP_SPLIT)
+			ceph_put_snap_realm(mdsc, realm);
 		close_sessions = true;
 		goto bad;
 	}
-- 
2.53.0

