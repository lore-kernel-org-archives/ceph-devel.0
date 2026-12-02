Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181383;
	b=1yHOlUG4Vr6ZRctuEx4CD9p5L4BTt9nJ3ZqzG5i5sJlfw/G6/fQuS5f7LiUBIy/e1F2g
	 AB44EZuChYMpOdD8Y4wW/dwc/8d2un1h8/lIYHV54BU5FXZJWy8AsuHSzNrSWFd+qf23X
	 KSRXyRNlp96pCdx2R4jNE4Vu1buzvYcZdx13Fr8f8rLSAlPSCC2k0au9Uk7nkOnu23pp8
	 lgag7u0objJIECkUlj4lFes3kstnDKq5cG0UecuaBglZc8vDW2Z79/g/pB5KXfGsYmHK5
	 +WynPDbbjkQTEBFZE+ayGZWBfq8Oc+zoW0rhQbQOzXSWU9jfLRyHCYc/lqY24w8stdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
	b=XV8y3wLA+tV8cqa8oGgOboV4P3k0CdsXOFutHVXMAJHUVnohCnPIGwUhq/Tk4UUH0ufL
	 hDrh0G05cMJbNZVPlrOVCAwUTyl66a6nQxyhpgqgiwSqT1bBvXsODDbO0P/+t1vRyK3mH
	 cts5hsu8z/zBgnG01nKCiJmEK0uhtedUAmk6UAFqXMDAMAVTBlS8Jt7img/XQj+5dUrZU
	 3oGmHH2khNrhVsTB33XXEfseBLsxORYZ6yMRTLbuvTybLFQ2/bWxwGM5ya7/+UZFVIssK
	 0n8H8sTx4zsNRXnaIVdDvsYQXu7C1wqd67QObpNKF4WmgNenkLxgam680sbbr3AtAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="okLSS/cn";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C44F606A682
	for <ceph-devel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C44F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okLSS/cn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so7643936f8f.1
        for <ceph-devel@vger.kernel.org>; Tue, 01 Dec 2026 19:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181381; x=1796786181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
        b=okLSS/cnuB/TqqHQ/GVsB95z0s3ZHM8CDHr6IdQG815UmAMDOYo4ODrJLXh+Mzz0VL
         KrNTYZd16h6tqetfETHz1Wdl6AkOkwFSLT8II8n/ItRswSWSKDrmLQO7T9/NtZXyLjBX
         e9CCaUyEGECUfOzSE8mcrHIehlIzXxQFxoP2NNmMuTnC8jCrLhD9hzfCO5/UKb2bk+UI
         t9rc/NyVPo+1mDXTPGcTIWTNmIQMQv6aTFX1PKCFVTDzEnrmycM8BWnt6Vw3l31GcYMv
         TmZ8b8kPYBCqKlnHGO70UPsslHvH5oE4HWYZaHFw0jrnC/QxV7g8XyaplD6A4m+VF2HQ
         +Xlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181381; x=1796786181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uYp2fmPwBfdYYuwqUjKyLhdALUczyw7+Z4gYZJpO160=;
        b=Oj14lTUq7AW0EFMzeyWZCTjBN2IbEprQezThOo4b+sksvGdSD/HGOi3uz4/XjjExNO
         4ZAIhw2F5CwY6r4wjvUIAtRZiaX+kp7TiaLtrqKhcMRvQ9AxUYSyP6J2lkRZVUygUvwy
         gWtJMvLdE8SGIGijgbiks5hjqfCMVdNbr1LQ7XDhgFkG1PjNymVtRLFR/q1gUN8gbhtO
         gHV9JHB153cHaMPXp823HfR4skbvOyggfsRSnkLjm1yDXrIw9350ygjDvw+hR3Dt06fw
         0VeFBKUvjDLS1FP+mMppPOsbu9NzlYEB5DroIkQvwcvHwBrz/8eG01ZCSPGtbLbVR8f5
         xK3w==
X-Forwarded-Encrypted: i=1; AL+hErExmTUC6jQUHcSec1/OCITdU+1pN5fKRQ2n6uz3vvVnAnW53UvMfd425LFLcis0aC+JoLnS1TIbqifu@vger.kernel.org
X-Gm-Message-State: APuU4Z9cXFG9iuhFNtGS8Mu60kkfgwG85/nBqdOPD9zyXgJjjrzUUTiy
	fYHcO4HHraYEygLe/NkcAlWj/I+GEW6i4Xukwb1UYy1R+kbKCc0PQh82
X-Gm-Gg: AZFdTZdrBnb4/nE1LNCbOc/i+zNTbmkGWZwrTZRT9NA+3H+6eHrpO0BcTLvz4TbpdCq
	Up0mqyATKmxDca8ZqvhxlaH3v0D6f7sFmWqQ4dtSWZ74R5Mo9spdU2O3QhEl+GDH3nblcpzlmYk
	i10FuI0jMd3UrpXlnSAX3sPCAtc29nEYH8pFFY6/myoab+q3lMJRkxp4/c21d8A/vyprUX/FzP8
	j9QA6tiw+SNc67vHd+Xi5nzb0/KO2RX9OaF5E4XmwAS7nkqXciKcM+o+w3Wo3J0wA8VxtbBgqKx
	aTPQoZ8MxrNk2aTyH+w0br3exY/WMS+X/lEzlbl5H+hiqDPPUwf1ppL3Mu0o28JqAda8iXaZl3U
	PhZsGA6yS5RRWXbGxNJhN1ZZ2rsm72nCEyq8/Sg68fzKGGLZx6VU10D8T2fVviYQzokeO/MtrAo
	Lkkdd/+JrIS/md33VFBtBOzR7bkf848QIG0shtlTOOqBlxHyntlwJ6lpBrIYoXc4cc6iTzYB/WD
	QjKumIzv81QqQIMNlcbvS50qjU3RQk3UtGefTDzOWZAi+99AtyOjxbR0o6sEC714+YQMzwgwuv5
	+6RL/P/Y2yyAmGkFTMVy57jNyb0OLByxsnzpaQ==
X-Received: by 2002:a5d:64ef:0:b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4abb367878emr81237586f8f.14.1796181380661;
        Tue, 01 Dec 2026 19:16:20 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:20 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org
Subject: [RFC PATCH v2 15/22] ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
Date: Wed,  2 Dec 2026 03:15:18 +0000
Message-ID: <20261202031533.1665444-16-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SHIFT is not a compile-
time constant, so it cannot be used in BUILD_BUG_ON().

ceph_fscrypt_blocks() asserts that a crypto block does not span more
than one page. Compare CEPH_FSCRYPT_BLOCK_SHIFT against PAGE_SHIFT_MIN
so that the assertion holds for every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ceph/crypto.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ceph/crypto.h b/fs/ceph/crypto.h
index d199dc8410fe..612f477e5164 100644
--- a/fs/ceph/crypto.h
+++ b/fs/ceph/crypto.h
@@ -122,7 +122,7 @@ int ceph_fscrypt_prepare_readdir(struct inode *dir);
 static inline unsigned int ceph_fscrypt_blocks(u64 off, u64 len)
 {
 	/* crypto blocks cannot span more than one page */
-	BUILD_BUG_ON(CEPH_FSCRYPT_BLOCK_SHIFT > PAGE_SHIFT);
+	BUILD_BUG_ON(CEPH_FSCRYPT_BLOCK_SHIFT > PAGE_SHIFT_MIN);
 
 	return ((off+len+CEPH_FSCRYPT_BLOCK_SIZE-1) >> CEPH_FSCRYPT_BLOCK_SHIFT) -
 		(off >> CEPH_FSCRYPT_BLOCK_SHIFT);
