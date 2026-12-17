Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526828;
	b=2NyYKJHC+F5HCGcs5UDtajNWFyxq4FDaOZ+eSwq3XB5Lp+uTmgKw6Bl6au6V9dIK0EaM
	 LAt+6oPwZS9s78udCMxh12VXDSoDIozrTVTOkefdgTXspBvTU9c60DweowTC1COAuPeDW
	 ieWhV5i98AG/eKLhFg/T4avEtXx0jMG0HKYsPIkV8kHk5h8yAeaIq4Wdl1t43h6IuWRHr
	 dzPCPc38pUbVZZM8rFN+7sOyTEEkhb+LIUWFL3xEoQFZ9BIgtN1G55goicx8a5pGh3VRX
	 OKUsjvGAViVpmV2oAmyr8ezJ5CBtFtF4jUi03UIDlDVUuOUBNePSAvo2zGjyBqEdqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
	b=S3G0p+kCPee6A1+PeAFhyNWlPxZxnUveP+ZakTVsls7ibKtG3sHFRozJUltqpz+JltdB
	 OUg2CJTXbZTw52lRHTXqwK5N8LSsnYXGk9Issy4B0RUjAmvQ2mQyh5bo28Uceu6J2IXur
	 fnEfefK+MR0iwn8m+XbCOgFpWE3A6NukU80ivZ3G3E4q0SyAJr8N1ylgVTj/zpPX5m6zt
	 U7hGxs5/EezBZQj4P/U+7LeMYOsRKtBhgsxxenb32fQJP9OHATymVDXSYaWy4roYDF9D5
	 EfzEN57buYoGRqF7+c01p69TSxs2tSHS3HznmbzdBTA6lg4njk64Xc5mbQM6WrOxMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="f/SbaBnH";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AC3606A861
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AC3606A861
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=f/SbaBnH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso326663f8f.1
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526826; x=1798131626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=f/SbaBnHzZvrUWL3MRg2QIZ0Y0I/hqW+2FaqqrhxpE4ZfXhaXUDPm2hUb/llbcqdHF
         swVwQdTCqWN3w2lH+MyuRFiVw/Ezhkvc/S8kAisj/D44qQFnn5Eqr+8YA8sHd4zi/UT8
         U8nc6uP4n3v/kIJNRWze6GL9BPWwUW9U3ZIP9//zg5o8lUFlZDM52/AHWQiymoqJU5yM
         HCdGrSPUwWfR1edwWiN1qqqS1/QELlaG3w2iKxT3BAuwOWktCtoK46wAdMWU/tcT9K1A
         0G994gK6BvVFgC1zxm5CukyqQJstuY4tQ45OG0VHVRzF/6SjUCnqjdSh63wj/OZOHIem
         PCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526826; x=1798131626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xlMnxr26fa85k+QVcqiRmS0Bcv7GVFvssYaKz2Kb30k=;
        b=X1HiCLcIke9+8RhHTQXSAIQU0PDs6M3OvE0PRJz1sCqnL2CkxUETdrSe4TQ3eGjOGK
         cBxCuTp5keW8Tx1n8ClC75TK8cKapd0EXq+cFB15B4EFF2IuMvtfq+z52lHjEvf7CHbg
         F+viYn9/RdzvB3DEsww/A2//7PyJYvn9LmLfg/LULabvfCi0cdoZIv122WlX6Pku1n6T
         l0WNV4V5O+whZgbGvGNsKz7Bnxu8des1xBcvDItt3nUh1zoNdh10asKgKjZ1atgUbsdg
         fWNxZWQ/Rzl8ivkL+9qudSRM9bvJwuHW7vwzsvjZmkwtJFjyiKGqWDNe9b+rCqjD61kH
         miLw==
X-Forwarded-Encrypted: i=1; AL+hErEZ/4bQU7lcURcx+MtlxbhVQNUCz2c/RAqEa+ZXjTBPHqr0SBsRYfX2aPQB5k6/C8bQxEArRH7SRPA/@vger.kernel.org
X-Gm-Message-State: AB4q+uGRK2cgI0Dr1Z/aZZz+iqhPK0JDcrsMPKQUEcqvp2TYoX/xlwzw
	QZn/EJTSBqNUKdyR5miydpuoP+ewmwo3GOnjIpsiOPm9HzPw4VqOO7t4ZshxkbMyyi8=
X-Gm-Gg: AZFdTZccq0dc5dy3244GriLWGSMFeWBY+usLkaeCQFgxqs4ATx9jwSAx+W+0ESDXOj2
	iNMdehBkt4ttgEKf/GcTso4wbGE46oJ4fKxxOwRSiMP0hi4wOjvN9ESgUlx/b+wgaaUXoMTrm05
	JZTWB7eNDRqq4QVDoUlTGQOdq3xKec53LOUhUmhyFa57p/Wiei11UfPWofReLsNEXxxjoQiML3J
	fHg1VpaZMmtpRhGflTK75BoiawKCNDPygH7MPZ/JBm2avIb/r1SEArL7gu2YpUDuBPy6/HWUMfc
	sbagua+5JYxG3aAusNO2aZT011Udr9xCdFpWksz9rgWtKIrJdUKE94qoahQM0esmq3ulKyoeAzG
	c5ukvmM17j6QBDlHgaEhCu4v88zHwc41bkLtHY185Q7oSlv20KN2FnP7T7j9uPYnTbgJil3vU2s
	y9S0a7TxiP2bLlh+0rMszBX9eGWKGRCBGl3A1BIJM6+Z4MaMqtbwJPcyTzO6KX7UcgPgd/s4QGE
	FJhOPrzDCIm7xoLIH/wh3agD/2fQAUk6slFeaQML1pbI3erYaAgq0nYqx7rZZUA0KLyu/gBCnmz
	tyC3dunH98SE70gzf/d1jBygYC4zgc/HpTjlXVYZ8FSXOgOMjRztayQzpkaf5XPnuxqgdF7IrrA
	CZh1rWdMBsLbiWIDPo0dm/XufZSXj2k86gzok+TLnBLC3hcMdVF4=
X-Received: by 2002:a05:6000:24ca:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ec1cfe5296mr4449953f8f.31.1797526826601;
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:26 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 27/43] ceph: fail async creates whose session was torn down
Date: Thu, 17 Dec 2026 17:59:39 +0100
Message-ID: <20261217165956.2732454-28-max.kellermann@ionos.com>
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

If the session of an async create is torn down while
ceph_finish_async_create() fills the new inode, the inode is left
without its cap: ceph_add_cap() adds none, or the teardown removes it.
The inode cannot be used without the cap, so fail the creation then,
like when filling the inode fails.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6d0a563b107f..d5fadd0077b2 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -765,6 +765,13 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
 				      req->r_fmode, NULL);
 		up_read(&mdsc->snap_rwsem);
+		/* the session was torn down meanwhile? */
+		if (!ret) {
+			spin_lock(&ceph_inode(inode)->i_ceph_lock);
+			if (!ceph_inode(inode)->i_auth_cap)
+				ret = -EIO;
+			spin_unlock(&ceph_inode(inode)->i_ceph_lock);
+		}
 	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
-- 
2.53.0

