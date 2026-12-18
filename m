Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=c66X2DLxLPnnakx/ce7vGqoJMJagBSxOl6Zfd37DIyKaXjYQtzShE2/zMLrKBsR0MDTR
	 xlkUVbe17mEKPZHdFbakrMhGP+V5sXLe/EbJLoBPDbrGjAuJw1MnkWMO1Q5hH5SPtiayC
	 C/H9idTasi6D6xdPwBQkBBfJK+Bzszn1SZJClh+6ZminwLGGuQCaCRnCrjT/cSdL0z3dX
	 32LJlhbXLVRCUskESgeekeCFk0vLIaO4fObNtOvXrCrkpLRob3j7SkX2AssyxFSOTZvO4
	 b+M/3pAsEgBUQUVRk33nXwraegi+dQJfVjDC4ZwUGj4Tz/cCdBbs8HptP0vNR+P3qPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
	b=41EG3jjdeUU+c2tZiKw7wxIUmAmXh1OrAqwIpmYnz8Zmo2/fOprRm1DuthAuivHwNJzF
	 KhYQbzDgTihCkNDevVKaUBxpnAIbWJvtlh4oDjeMRrcTFSwXEMw8DtnDGXiYDWcXmqO35
	 H5pdo5AA8GuXz8dAlgwZwFJOAWZfgmWqfJxY2oVa8w8grunQxef1HFaN8WG0MnoVoQSQS
	 v6rh4yJM0i/lImTp2T1rEhWks4dMxTAz7BBcHWB0Ya5GWr7Xr6xnSEg5HSnUcMxBDhgXJ
	 w7eN7dtbyg5Udhv0+smbS5YDCg6OUgw6ORF/cixh02DuEe8e8+FKNGyUi7oCxutwRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89F460A3803
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89F460A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso14201485e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596739; x=1798201539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=Bb5nRsO9m/6Xu0LdYFfAKBHDNG7zlUUTPdwadUBRTzOCDLGjhKs7swt3acgkf7gWHY
         9iAoTyw/1tkrWK9D0VfTWXrJ+2Il6C8FKdT30yi4S10+qStvLCXh/4EHAGdR5YINqcuk
         gJwwZRRUVT6pwELpXQKz0UvxEF9pKQN9FOteNVvz5ejBgNqy17xbNS3uEbkIP7lR4Ffi
         LznzXBsCyZDlcS5Z5MDSRzXGnl0dWQTwlfd2zkwTLCVriORvUxIPGRh1NNOONm6rxQAi
         FrO4x0K8ezwseLt6MjMWL/NEBXd7uVmuaqYFSbZAb+lu3WaIlJb7KT8Ei20XAQtU4cZU
         ETFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596739; x=1798201539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=Dtnygk9Wsq9M6/WMTMZdEWnBu+lNTE8EUIfpABlym190vu1B8WN1XRUL4yZWo29wSH
         19nuUbttm3Ie/T8+oOY9pAp0LrORw8L9NbJEsSVPNLTcHYmu0ue8zgW3HJKeibC1a/w2
         fskfAfCLx6ovJqsgbPJzNipKlqriIIfn26odLdvQADy6U0wvm1rUUlBhSqMxgViVDYaj
         M4at2v2xssK/9jyL1bK6lNZ/zEl7D/Ao6HWQlf6TMwRbR4m55QPH0B9L66mE0oyJM2Zn
         4QEHYPEawMxKQK7qxEMAdeHWyvNWe6B13zj2a59S7vZgKzDEyiFDczLt3AtAijsqQs3/
         F8WA==
X-Forwarded-Encrypted: i=1; AL+hErGuSVYuQBIbZu2+wlxfVlFkb+81aZCd88+/Mm4FB4blfOUaFUT8lDyHcPzLGi2zkIb5qpz/TAHGJSoi@vger.kernel.org
X-Gm-Message-State: AB4q+uGJgF332KvFntEjq+EJz2n+qEbG0fGNIl/YPgk7mv+YEZC1CJqN
	0zO8JKfHcznosSWLL4+mFNi/RIbYtF20igPQTyWS+NDA/Tk0m+tDhsONVF/oUIE1xsg=
X-Gm-Gg: AZFdTZfIDoYIE+KyxFtH32Noy+9/1CeIFahVJ/b5RpSxhmJFQoBNqpv3UILOtq0rygL
	rWGNun10GoNSJHH8+5Jf8oTRfuG0yKq0PwdTHAhNHx16Zj8u+swM5DN2ab8VD/AHkhDnDogcTr9
	Xv+9HJelmb1NmoswxegyQh4iqAiXTxTg3i5LS8PxxHkF0k34oY9utEo292II7PxcHnikb44OTtK
	ZcP56dyuM5+O+YlKhwVkcGy0+NSB6GDfOPXrTzRvq9rAI6yK76UcfavzxNSqVXXTz6n6EOLLN83
	1OA9va34h14LcTYe/RS2xInvshJeWtvkUjZfnKoCwX+M64BUBZtwr0Aaqh1omPr0/7YkZs3qeKC
	ji8a5JP1+e8KWGKs5DTSVQvjHHDNGQ+KYA76Ha2N3FCVMx8cgKVBTfQiBJbj3OgfAn1fhteVIKh
	6DEFhpuRiDnUjEzQOw6zEqMZngDXxo/mPwG7AEEAsrqp7d+qNonvfNlaD1T98e9czUEDHJ6g/Kv
	6xod2bPsfvcNAOu3/LT7Qsd+88SrLs22GrMoMzTZxXpBX3Pv9V1zThPhf3bpO57l8017lcX7NGF
	J8DYUvOp7jr5EtHmObNZThNAgBPh5QjNI9XKRdFy4omOwXiHFYidAy5DNMXzT7djUzpCbwAgZsj
	LwbGwQhruAuaIYgoYcqLAfUmM0VP5QHfnpKriDxF4xlXpC9SkLIDF+G2jM5VJwdpJvurU7/h80Q
	==
X-Received: by 2002:a05:600d:6510:10b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd9e116351mr66694125e9.22.1797596739181;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 08/51] ceph: fail new inodes with iget_failed() if filling them fails
Date: Fri, 18 Dec 2026 13:24:42 +0100
Message-ID: <20261218122526.3429257-9-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index c60e4d8a1908..d01ea72e959e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

