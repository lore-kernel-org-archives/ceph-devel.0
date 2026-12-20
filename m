Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762808;
	b=p9rGQAauek5BiiKd7qkk/RCMdqxpT+QpFYyu/zX60y7Jhk8Km73pzpot5epgYVTDBeTC
	 vyFDzZDQfb6p9iqpXuBTc3x1xs/QuPujaAuvY6//ZDWfj5c1WEDjt/ovrXBNiE/BFNyEK
	 4tWkwfJubcFhoUaoacKArOU07iAb9sINbUikd6c5EOgom0tS86y6OB4gKYu8xBChpODgD
	 ktSzKL0O5KWzUk/t1fI2IQRqaeVHMymyH+9QNdPdJ3vgK8Sfd7WddgcPh9V9MVO6ozQnI
	 xMWW/+Xnn+taHsawcpQ8d+XjTfRmj1XZMgmC2XjHWcKjhNI2ISn+gS1fRgOUrUlU2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
	b=nc+na+PrTrDq9bac0vxVDBcroJNSTFQu6uh7S3LFxFan90POwaYSmz/0rgpeBxTk34ce
	 9MFoea/oVDVALC2MI060SwehYrJIpNIg3NYyMTv7ZltIbxXcVFppsimBzbltbT+sAQn10
	 aCBemMP892vChIFUr3UEUdK7GwglHKu3m+38wuseS1XjC4FIMlFgPtj6oGCnJZgeOFKYf
	 Fr3TEVoOxG3g44uWX0Vn83XKj+hiGlJDlwKyWdMwjjLd9JmngDhYJN0CtzUjijoOarLIP
	 LDzEn2YilES3HMfRog3kcdR66tcVUl4Fdx/NMqqtSqH+PsL55T73UhHlR/xDTfGxAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3zhbRyE;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8978606A684
	for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 10:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8978606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3zhbRyE
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3974c774fso2186718e87.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 02:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762806; x=1798367606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
        b=E3zhbRyEMw6fVlqGLF9gQcHhQRu3hYL1GPo3YcVQ1Y3xJFTohAbfp8ei/gVnYdQaZN
         3RgBKnh1tN7Lo00cjW+jgQ1ykzD5kOwEtnnRrsLDvsCZ66QwTax0IIPfcLBj/pW5msvp
         C5mD/7/xpNq1l6OBKRmxAPXd6SBVlbZxzZZN9vYpc8L8a3Y/auNgPivVCSvag/hUJIP+
         FuD1+TBCTA5Fqqx6MQ1HkKhNj5ucrQcazkVV8lHXk4JMuOvQDy3KjjA/xpvqWCdCpFBG
         X8707FaKiwCgrIlUfWH68iXYdHHO4RJ8ncbYl5Nbfp5GeijoCpY4mK5NknDfWCLfWLRj
         QnKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762806; x=1798367606;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzxXrxWwj//GgogROYyxBu+jCJzI9RHTvbFxiZsgIqI=;
        b=EjhCYTuPCSJZBzb7taC9IH6wcnEetcpTiyW18quitm/4/CsslMU637Sh5q/nBm79uH
         xpH6+2PHPot8384YyQLZHfLr7JD0YHJUPJNS2GrOxyWBJb8U+2dXUYTNnVrQPks3bgoO
         tL0Dxd+9S70kqHnyTlVoN6Em3w1FZ2Jjlc/gy/iiFhe9PLIFAQDgiX7Mcvfqpq7otE1L
         72GGzTwvyMgFMwwZMpDdZ7ahn+7I9BwjNAGQxyxuaoNn9NK3/uFitb/z7WYwqKcgt7GG
         D2tQ+SYztKx/jDuPCD6ZPc4wOj0DvFQkuZn7IcZAvey3aTfh3gIs1mrmv5XoQo84MlMP
         0elw==
X-Forwarded-Encrypted: i=1; AL+hErEXzEmI2cHn6Z8MKPoyNdMvO4cCH5Dqdg7RenEhQeRRaA7u8Qldbh7CxCqWvSkoB2MevGPF/K1AXU6F@vger.kernel.org
X-Gm-Message-State: AB4q+uFuMzP2KQGWJgcwlvoXAfwopGKsagUTcPUE+RKDIxCsIAt5GX48
	ignrkI3zdh4wswTRzfMaMInRolErsvVwu6k0KTa7UcP59WGZkUfyXeua
X-Gm-Gg: AZFdTZfHcH20Osm4eBGWugkG+J6Nu6cS6XCjWiNBEVCXsrBidEWtsKAg2lvN1OxvV5v
	XkQxzwy7Byw0pkSUHT7NlDQs4hiMxkuDttrQ4HUR1c4/mTuZw/aW6DepS15XSevB6wVzLjRfsdG
	zC9ZWXLsV5qj8Pb/ANi0HQ8u8k3ddLtmsqE9OqtL9nW3lPo23RFGhpCfJN/reAcpP+51+9popaN
	qKuO97XSWsurQibRSyDZnOWxPNMX+zoY6oopWKEoT9+WCN1GIqQLCV5ySbQjuHwBaiapnJMgHqv
	DqbNvcQ+53oSPbQbCHItc6iORXLDSyv0/5AVdnPWgXD3CJcEXWI8nYBWCY5p9lX+0XbywKOEZyR
	0WhYEjnAJo5U1whHkVOA8AZ8ASIya13n0CCfOPXxXyIqi4D1Htz6arRS5dh0weg5q011nsvCnaD
	9vY5vXmqcX27lUzce/gIth3Ydk+8Yd2a8k3yFzEfE234tNJtdzT745SraPRv3A5tMIzFR0dLaDE
	78vhmNNjEOqIWHoFNkiTyXRPeEOAwOLhctNxaQSR4xCsYtDayj3IHGzwkcVnWiLdeJG+1aZHpLD
	1nUzLvTWrjsCUMd0waZYaptma0o4JTkG6/osJSOfTXRNRcp9oiKOGzoMQnPyW1dgMtMM
X-Received: by 2002:a05:6512:234a:b0:5c5:5377:d98b with SMTP id 2adb3069b0e04-5c580a863ebmr766085e87.21.1797762805599;
        Sun, 20 Dec 2026 02:33:25 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm839351fa.38.2026.12.20.02.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:33:24 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com
Cc: dongsheng.yang@linux.dev,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH] rbd: fix a heap OOB read for snapshot names of a format 1 header
Date: Sun, 20 Dec 2026 10:32:17 +0000
Message-Id: <20261220103217.165683-1-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rbd_dev_v1_header_info() re-reads the format 1 header object until it
observes a stable snapshot count, but doesn't do the same for the
length of the snapshot names region.  The ondisk buffer that ends up
being handed off to rbd_header_from_disk() is sized for the count and
names length from the previous iteration, so if the names region grew
between the two reads while the snapshot count happened to stay the
same -- say, because a snapshot was renamed to a longer name in the
meantime -- the memcpy of the names overreads the ondisk allocation:

    snap_names = kmalloc(snap_names_len, GFP_KERNEL);
    ...
    memcpy(snap_names, &ondisk->snaps[snap_count], snap_names_len);

Note that the full-read requirement makes the "names region grew"
case the only possibility on a well-behaved cluster: a header that
shrank produces a short read and the loop bails out with -ENXIO.
A misbehaving OSD can trigger the same overread without any race,
by reporting a snap_names_len larger than the names region it
actually returns for an iteration where the snapshot count matches.

Capture the names length before re-reading the header and re-read
until it is stable, as is already done for the snapshot count.

Reproduced with KASAN (clang build of v7.4-rc7) in QEMU against a
single-node Ceph cluster, with the header object concurrently
rewritten between two names lengths (100 and 300 bytes, the
snapshot count held constant):

    BUG: KASAN: slab-out-of-bounds in rbd_dev_header_info
    Read of size 300 at addr ffff8880012b5e80 by task busybox
    __asan_memcpy+0x29/0x70
    rbd_dev_header_info+0x7b4/0x1240
    rbd_dev_image_probe+0x507/0xa30
    allocated 228-byte region [ffff8880012b5e00, ffff8880012b5ee4)

With this patch, the same setup produces no KASAN reports over
hundreds of map attempts.

Fixes: 4156d998409b ("rbd: separate reading header from decoding it")
Cc: stable@vger.kernel.org
Signed-off-by: Ali Doosti <01alidoosti@gmail.com>
---
 drivers/block/rbd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/block/rbd.c b/drivers/block/rbd.c
index 54892ea50548..633632584699 100644
--- a/drivers/block/rbd.c
+++ b/drivers/block/rbd.c
@@ -4869,6 +4869,7 @@ static int rbd_dev_v1_header_info(struct rbd_device *rbd_dev,
 	u32 snap_count = 0;
 	u64 names_size = 0;
 	u32 want_count;
+	u64 want_names_size;
 	int ret;
 
 	/*
@@ -4906,10 +4907,11 @@ static int rbd_dev_v1_header_info(struct rbd_device *rbd_dev,
 			goto out;
 		}
 
-		names_size = le64_to_cpu(ondisk->snap_names_len);
 		want_count = snap_count;
+		want_names_size = names_size;
 		snap_count = le32_to_cpu(ondisk->snap_count);
-	} while (snap_count != want_count);
+		names_size = le64_to_cpu(ondisk->snap_names_len);
+	} while (snap_count != want_count || names_size != want_names_size);
 
 	ret = rbd_header_from_disk(header, ondisk, first_time);
 out:
-- 
2.34.1

