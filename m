Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=Kr2LFOOCkul/VCtaKyqco7JqmyXGg5oaBAdLc88Xrr9S3FsUvbTzUDYUKK0CW9aELGsC
	 pe5rz4vMZ0rW0CjsFfxK3G9YkRK0BYOavov/dOgMk1+/CQC143TE9eIGLz5AZyLffHYzw
	 4xb+5yS5D/xCSgeklFjlGb75nKfyUxAp1qOJqjT4Pcn7tcBOm1n43BA5AuMDaZS2PtmeI
	 bd4PnoFclewGi/SJaiL78xX4/g9CzWbXUepB+IKTve4PWJJvJeosd7hYe5q+cLHcYRh2K
	 umUMf/FIs+3SiJd7xM0FA1ElL94gh8aZeICUpjfVlZw1GlyZFPUr//tO+B0dG9KUY/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=VTOPJPbTwhOPFC/sdHhJxsKd9clNA4oMZcV9STCvxJBwOIvBL1YTArHz8ESJa+wH7ZiP
	 biJ5oPT7Kb9mV8xk1fFCYT1xLKfzLYFBd7yQ5cPQ568dDlm8R2ap539KkjlzfdDwSIe0T
	 gZ3lbqFUNJlZS5eeO9id8M3U+q7mmNY/SD+0NTrZ45QQPyMUjm7Qb5zdavVLmGmZqJuEN
	 vFarZemOnckYURil2YGuZlAkoe71XvRKTdnEFGu7XY35K3GcrxqYatW+elqovDINYEJj+
	 UTgiUTqqwdnMA/YQb4CfkAVLjPAtuX0ZCg9k3nyzWfpbol4tCjE2smeXmPJYb58unZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D10606AAEE
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D10606AAEE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so4187945e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=ZrBsbSjNOxUyVN5SvhNA/aJKGqZS/w4yApL7Hc/3kApN71mb60sh6Eo5h9Vqns4mL9
         R2QnRDADCzCFaJ+U2M0Gxzexio4oJOymxOxgMKVnY/X8M/OG3JGxX5cAyAqXZ4KZuMZB
         FbFtWJ6oO5jKE6bd/x0uCh4XFvoqcynfapZ/T42bKCcRqM+DWgcGgCCkit5bZHyo6r+4
         yEspGszZalZiEUc71bRLAURw7GnO2GRNfkDY2czNxT2kzV3FBWxwtKDiBBVBHgtMeghp
         plqKs70ZNtSmUWj0QwMAAVwPJmqinRbhYpLtf8LkhZRqcRlIHnl6KG/3yktjcQQ8JZTp
         HV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=UBU5LU79K/yXPIlGpVr0sZfXBTByXtOv9958mN4wSN3rMJ03xnJ1ysokcXk3LutotU
         mYwsQvLye51UjJA7mGlYXFJoSqO3GOGfSAcU+/Ou9ctzyofvbOG8w21BhaUT5/8CSaYl
         5iQcJsLYVihta+k9lWLBgsik95rS7anQJubDvSIy5WQTwJYrk3cItK+GFpIpycVqCGs/
         0iZVgspJkrE7y73Q8PFp6psDOaFMqfftACG9qVDvenZF2Gqbs4oFJov4dOAzvWqXFQY4
         yBxU3LfiZwoYCrts8uZ2TvrD0YIogbTtQTuqHZlM3eH8Aowh8+GNzQ6YvG81iI1zkHrv
         kxZA==
X-Forwarded-Encrypted: i=1; AL+hErFxCSt9pOSyL7iiVNEeUt+HU8tWRpQ1oixmQOvObYlIc+dGZ0qn2uYhDWlJe4+RcGZARZi7Vf/AgzUi@vger.kernel.org
X-Gm-Message-State: AB4q+uFnvFzPseYchxOmpQ/BaJcEOzF9MBgyS6KsFaX9BqGFYb9s9wpx
	qzeWjzsetraPJyPhxJeaE/kuuW9pf/q8WTehLBdtKNmG+3nDCiSrtHjZKMHrlnevj5I=
X-Gm-Gg: AZFdTZfRk/CgTmTkVapRLkLEG3CpmMrNWaVyg5/9tLTIv+078Xau5OT2tgELBrMYkJN
	/DjCdlYxlXJPKLh0sswaQozzunIqtm7ruLX/1urcZOvOVjokxQmXkitXYPHU+M809P82vziIVQC
	HzUdLz4L70XY1LqQS2mIXtit6JvQACR5nDEWZo9q4Hilq+W79jMsvakpfSWvlQlSm+/cij7uVnJ
	6B/iz9+rq4rHNHVHRGszP47CAVMoyFzDx7JsTSdmDNx465Laq5dVYrVQCRem/ZlfMp3palx7UEC
	9sxM527KuEmtdb5p3LwqnU6I42T9RXXjR4HnOKZem9d/OqXtb3szAlZntF+mOucflCSkUhGuEO8
	hBvTUWdBZ4vXscNeAAR1eToJq2rxbEufAQkGy2mGLSfgB0azy+s3pOmE+9Kpr4sls3dj1p6kqJ7
	+9RnxQdDWrQ2zOgtNBTCc/+H5s2mbXOZ77GVxrj7LFdSn1RFqeW111jjwSRoGEZk3wr3qn0EtOi
	qdn0gHfHNz8Ja6eY2FJYWzH/2+pESzOH9un5EFQjbwaDgKTupNsCfEICMbLvfQY5wNOqjgVeZeG
	6EdyULHEY591+4mKwmfxsEcya0NlJcyefjb6pd8JtKL/9K0YIOxB9o/DBlUyY0UNj39H1TRwaDi
	0l8yX4Iaj2uln6F5PDrwzoWJ4rm5/j+gJ40XV/IXHxphKpkCvAog=
X-Received: by 2002:a05:600c:6215:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bd9e11ba15mr82139415e9.12.1797596749461;
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 22/51] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Fri, 18 Dec 2026 13:24:56 +0100
Message-ID: <20261218122526.3429257-23-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

